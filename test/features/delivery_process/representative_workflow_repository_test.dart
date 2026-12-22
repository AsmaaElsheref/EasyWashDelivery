import 'package:app/core/constants/endpoint.dart';
import 'package:app/core/data_provider/remote/dio_helper.dart';
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo_impl.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DeliveryProcessRepoImpl repo;
  late List<RequestOptions> requests;
  late Map<String, dynamic> order;
  late List<Map<String, dynamic>> assignments;
  var failDetails = false;

  setUp(() {
    requests = [];
    order = {'Id': 42, 'ReceiptAndDeliveryMethods': 1, 'TrackingStatus': 4};
    assignments = [];
    failDetails = false;
    repo = DeliveryProcessRepoImpl();
    DioHelper.dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/'));
    DioHelper.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          requests.add(options);
          Object? data;
          if (options.method == 'PUT' || options.method == 'POST') {
            data = null;
          } else if (options.path.startsWith(EndPoints.getOrderById)) {
            data = order;
          } else if (options.path ==
              EndPoints.getAllDeliveryProcessForCurrentUser) {
            data = assignments;
          } else if (options.path == EndPoints.getOrdersForRepresentative) {
            data =
                assignments.map((assignment) => assignment['Order']).toList();
          } else if (options.path.startsWith(
            EndPoints.getDeliveryProcessWithOrderDetails,
          )) {
            if (failDetails) {
              handler.reject(
                DioException(
                  requestOptions: options,
                  type: DioExceptionType.connectionError,
                ),
              );
              return;
            }
            data = {'Id': 42, 'Order': order};
          } else {
            throw StateError(
              'Unexpected request: ${options.method} ${options.path}',
            );
          }
          handler.resolve(
            Response(requestOptions: options, statusCode: 200, data: data),
          );
        },
      ),
    );
  });

  tearDown(() => DioHelper.dio.close(force: true));

  test(
    'acceptance rechecks method and stage before creating an assignment',
    () async {
      final assignment = DeliveryProcessModel(orderId: 42);
      order['ReceiptAndDeliveryMethods'] = 3;
      order['TrackingStatus'] = 2;
      expect(
        (await repo.insertDeliveryProcessForCurrentUser(
          deliveryProcessModel: assignment,
        )).isLeft(),
        isTrue,
      );
      expect(requests.where((request) => request.method == 'POST'), isEmpty);
      order['TrackingStatus'] = 0;
      expect(
        (await repo.insertDeliveryProcessForCurrentUser(
          deliveryProcessModel: assignment,
        )).isRight(),
        isTrue,
      );
      expect(requests.where((request) => request.method == 'POST').length, 1);
    },
  );

  test(
    'D: customer-collection delivery is blocked before the PUT API',
    () async {
      order['ReceiptAndDeliveryMethods'] = 3;
      for (final status in [2, 3, 4, 5, 6]) {
        order['TrackingStatus'] = status;
        final result = await repo.deliveredDeliveryProcessToClient(
          deliveryProcessId: 42,
          images: ['receipt.jpg'],
        );
        expect(result.isLeft(), isTrue);
      }
      expect(requests.where((request) => request.method == 'PUT'), isEmpty);
    },
  );

  test(
    'laundry pickup is denied for customer collection and before readiness',
    () async {
      for (final (method, status) in [(3, 3), (1, 2), (1, 4), (2, 3), (4, 3)]) {
        order['ReceiptAndDeliveryMethods'] = method;
        order['TrackingStatus'] = status;
        expect(
          (await repo.pickedDeliveryProcessFromLaundry(
            deliveryProcessId: 42,
          )).isLeft(),
          isTrue,
        );
      }
      expect(requests.where((request) => request.method == 'PUT'), isEmpty);
    },
  );

  test('A/B: full flow allows laundry pickup then customer delivery', () async {
    order['TrackingStatus'] = 3;
    expect(
      (await repo.pickedDeliveryProcessFromLaundry(
        deliveryProcessId: 42,
      )).isRight(),
      isTrue,
    );
    order['TrackingStatus'] = 4;
    expect(
      (await repo.deliveredDeliveryProcessToClient(
        deliveryProcessId: 42,
        images: ['proof.jpg'],
      )).isRight(),
      isTrue,
    );
    final mutations =
        requests.where((request) => request.method == 'PUT').toList();
    expect(mutations.length, 2);
    expect(mutations.last.data, ['proof.jpg']);
    expect(requests.map((request) => request.method), [
      'GET',
      'PUT',
      'GET',
      'PUT',
    ]);
  });

  test(
    'all four transitions revalidate fresh order context and deny skipping',
    () async {
      order['TrackingStatus'] = 0;
      expect(
        (await repo.deliveredDeliveryProcessToLaundry(
          deliveryProcessId: 42,
        )).isLeft(),
        isTrue,
      );
      order['TrackingStatus'] = 1;
      expect(
        (await repo.pickedDeliveryProcessFromClient(
          deliveryProcessId: 42,
          images: [],
        )).isLeft(),
        isTrue,
      );
      order['TrackingStatus'] = 3;
      expect(
        (await repo.deliveredDeliveryProcessToClient(
          deliveryProcessId: 42,
          images: [],
        )).isLeft(),
        isTrue,
      );
      expect(requests.where((request) => request.method == 'PUT'), isEmpty);
    },
  );

  test('failed detail lookup and cancelled orders cannot mutate', () async {
    failDetails = true;
    expect(
      (await repo.deliveredDeliveryProcessToClient(
        deliveryProcessId: 42,
        images: [],
      )).isLeft(),
      isTrue,
    );
    failDetails = false;
    order['IsCancelled'] = true;
    expect(
      (await repo.deliveredDeliveryProcessToClient(
        deliveryProcessId: 42,
        images: [],
      )).isLeft(),
      isTrue,
    );
    order.remove('TrackingStatus');
    expect(
      (await repo.deliveredDeliveryProcessToClient(
        deliveryProcessId: 42,
        images: [],
      )).isLeft(),
      isTrue,
    );
    expect(requests.where((request) => request.method == 'PUT'), isEmpty);
  });

  test(
    'C: active and completed classify by method, not DeliveryProcess.Status',
    () async {
      assignments = [
        {
          'Id': 1,
          'Status': 3,
          'Order': {'ReceiptAndDeliveryMethods': 1, 'TrackingStatus': 2},
        },
        {
          'Id': 2,
          'Status': 1,
          'Order': {'ReceiptAndDeliveryMethods': 3, 'TrackingStatus': 2},
        },
        {
          'Id': 3,
          'Status': 1,
          'Order': {'ReceiptAndDeliveryMethods': 1, 'TrackingStatus': 6},
        },
        {
          'Id': 4,
          'Status': 1,
          'Order': {'ReceiptAndDeliveryMethods': 3, 'TrackingStatus': 1},
        },
      ];
      final active =
          await repo.getAllRunningDeliveryForDeliveryProcessForCurrentUser();
      final completed = await repo.getAllDeliveredForDeliveryProcess();
      expect(
        active
            .getOrElse(() => throw StateError('Failed'))
            .map((item) => item.id),
        [1, 4],
      );
      expect(
        completed
            .getOrElse(() => throw StateError('Failed'))
            .map((item) => item.id),
        [2, 3],
      );
      expect(
        requests.every(
          (request) =>
              request.path == EndPoints.getAllDeliveryProcessForCurrentUser,
        ),
        isTrue,
      );
    },
  );

  test(
    'list responses without Order hydrate from authoritative details',
    () async {
      assignments = [
        {'Id': 42, 'Status': 1},
      ];
      order['ReceiptAndDeliveryMethods'] = 3;
      order['TrackingStatus'] = 2;
      final completed = await repo.getAllDeliveredForDeliveryProcess();
      expect(
        completed.getOrElse(() => throw StateError('Failed')).single.id,
        42,
      );
      expect(requests.length, 2);
      failDetails = true;
      expect((await repo.getAllDeliveredForDeliveryProcess()).isLeft(), isTrue);
    },
  );

  test('home requests New orders and only offers eligible pickups', () async {
    Map<String, dynamic> candidate(
      int id,
      int? method,
      int? stage, {
      bool cancelled = false,
    }) => {
      'Order': {
        'Id': id,
        'ReceiptAndDeliveryMethods': method,
        'TrackingStatus': stage,
        'IsCancelled': cancelled,
      },
    };

    // The backend controls which orders are released to representatives.
    // Include stale rows to exercise the client's additional eligibility checks.
    assignments = [
      candidate(1, 3, 2), // Customer collection task already ended at laundry.
      candidate(2, 1, 2), // Existing assignment waiting at laundry.
      candidate(3, 1, 3), // Ready for return by the assigned representative.
      candidate(4, 3, 0), // Representative collects, customer picks up later.
      candidate(5, 1, 0), // Representative handles both legs.
      candidate(6, 2, 0), // Customer drops off at laundry.
      candidate(7, 4, 0), // Customer handles both legs.
      candidate(8, 1, 0, cancelled: true),
      candidate(9, null, 0),
      candidate(10, 1, null),
      candidate(11, 1, 1), // Already collected from customer.
    ];

    final active = await repo.getAllOrderForRepresentative();
    expect(requests.single.path, EndPoints.getOrdersForRepresentative);
    expect(requests.single.queryParameters['filter'], 'New');
    expect(
      active.getOrElse(() => throw StateError('Failed')).map((item) => item.id),
      [4, 5],
    );
  });
}
