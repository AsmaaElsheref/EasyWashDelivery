import 'package:app/core/errors/failures.dart';
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/order_with_details_model.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_actions.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_progress.dart';
import 'package:app/features/order/data/models/order_model.dart';
import 'package:app/features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/pickup_from_client_cubit/pickup_from_client_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/pickup_from_laundry_cubit/pickup_from_laundry_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/deliver_to_client_cubit/deliver_to_client_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/deliver_to_laundry_cubit/deliver_to_laundry_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/upload_delivery_image_cubit/upload_delivery_image_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/upload_receipt_image_cubit/upload_receipt_image_cubit.dart';
import 'package:dartz/dartz.dart' hide State;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  Future<void> showTracking(
    WidgetTester tester, {
    required int method,
    required int status,
  }) async {
    final repo = _WorkflowRepository(
      OrderModel(receiptAndDeliveryMethods: method, trackingStatus: status),
    );
    final details = GetDeliveryProcessWithOrderDetailsByIdCubit(repo);
    await details.getDeliveryProcessWithOrderDetailsById(ID: 42);
    addTearDown(details.close);
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        startLocale: const Locale('en'),
        saveLocale: false,
        path: 'assets/translation',
        assetLoader: const _TestTranslations(),
        child: Builder(
          builder:
              (context) => MaterialApp(
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                home: MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: details),
                    BlocProvider(
                      create:
                          (_) => PickedDeliveryProcessFromClientByIdCubit(repo),
                    ),
                    BlocProvider(
                      create:
                          (_) =>
                              PickupDeliveryProcessFromLaundryByIdCubit(repo),
                    ),
                    BlocProvider(
                      create:
                          (_) =>
                              DeliveredDeliveryProcessToClientByIdCubit(repo),
                    ),
                    BlocProvider(
                      create:
                          (_) =>
                              DeliveredDeliveryProcessToLaundryByIdCubit(repo),
                    ),
                    BlocProvider(
                      create: (_) => UploadOrderDeliveryImageCubit(repo),
                    ),
                    BlocProvider(
                      create: (_) => UploadOrderReceiptImageCubit(repo),
                    ),
                  ],
                  child: const Scaffold(
                    body: Column(
                      children: [
                        TrackingProgressSection(),
                        TrackingActions(deliveryProcessId: 42),
                      ],
                    ),
                  ),
                ),
              ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder actionButton(String text) => find.ancestor(
    of: find.text(text),
    matching: find.byWidgetPredicate((widget) => widget is ElevatedButton),
  );

  testWidgets('A: full flow ready at laundry shows enabled pickup button', (
    tester,
  ) async {
    await showTracking(tester, method: 1, status: 3);
    final button = actionButton('Pickup from Laundry');
    expect(button, findsOneWidget);
    expect(tester.widget<ElevatedButton>(button).onPressed, isNotNull);
    expect(actionButton('Deliver to Customer'), findsNothing);
    expect(find.text('Deliver to customer'), findsOneWidget);
  });

  testWidgets('B: full flow received from laundry shows customer delivery', (
    tester,
  ) async {
    await showTracking(tester, method: 1, status: 4);
    final button = actionButton('Deliver to Customer');
    expect(button, findsOneWidget);
    expect(tester.widget<ElevatedButton>(button).onPressed, isNotNull);
    expect(actionButton('Pickup from Laundry'), findsNothing);
  });

  testWidgets(
    'C: customer collection ends progress at laundry with no return actions',
    (tester) async {
      await showTracking(tester, method: 3, status: 2);
      expect(find.text('Deliver to laundry'), findsOneWidget);
      expect(find.text('Laundry processing'), findsNothing);
      expect(find.text('Pickup from laundry'), findsNothing);
      expect(find.text('Deliver to customer'), findsNothing);
      expect(actionButton('Pickup from Laundry'), findsNothing);
      expect(actionButton('Deliver to Customer'), findsNothing);
      final completed = actionButton('Delivered to Laundry');
      expect(completed, findsOneWidget);
      expect(tester.widget<ElevatedButton>(completed).onPressed, isNull);
    },
  );

  testWidgets(
    'customer collection cannot acquire a return button at later statuses',
    (tester) async {
      await showTracking(tester, method: 3, status: 4);
      expect(actionButton('Deliver to Customer'), findsNothing);
      expect(actionButton('Pickup from Laundry'), findsNothing);
    },
  );

  testWidgets('full flow waits without an enabled action until laundry ready', (
    tester,
  ) async {
    await showTracking(tester, method: 1, status: 2);
    expect(
      tester
          .widget<ElevatedButton>(
            find.byWidgetPredicate((widget) => widget is ElevatedButton),
          )
          .onPressed,
      isNull,
    );
    expect(find.text('Pickup from laundry'), findsOneWidget);
    expect(find.text('Deliver to customer'), findsOneWidget);
  });
}

class _WorkflowRepository extends Fake implements DeliveryProcessRepo {
  _WorkflowRepository(this.order);
  final OrderModel order;

  @override
  Future<Either<Failure, DeliveryProcessWithOrderDetailsMODEL>>
  getDeliveryProcessWithOrderDetails({required int deliveryProcessId}) async =>
      Right(
        DeliveryProcessWithOrderDetailsMODEL(
          id: deliveryProcessId,
          order: order,
        ),
      );
}

class _TestTranslations extends AssetLoader {
  const _TestTranslations();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
    'اتصال': 'Call',
  };
}
