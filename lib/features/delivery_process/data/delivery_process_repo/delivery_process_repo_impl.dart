import 'dart:io';

import '../../domain/representative_order_flow_policy.dart';
import '../../domain/representative_order_action.dart';

import 'package:app/core/errors/failures.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:app/features/delivery_process/data/models/order_delivery_image_model.dart';
import 'package:app/features/delivery_process/data/models/order_receipt_image_model.dart';
import 'package:app/features/delivery_process/data/models/representive_statics_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/constants/endpoint.dart';
import '../../../../core/data_provider/remote/dio_helper.dart';
import '../../../order/data/models/order_model.dart';
import '../models/order_with_details_model.dart';
import 'delivery_process_repo.dart';

class DeliveryProcessRepoImpl implements DeliveryProcessRepo {
  @override
  Future<Either<Failure, void>> deleteDeliveryProcess({
    required int deliveryProcessId,
  }) async {
    // TODO: implement deleteDeliveryProcess
    var response = await DioHelper.putData(
      url: '${EndPoints.deleteDeliveryProcess}$deliveryProcessId',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        // clientByIdModel = ClientByIdModel.fromJson(response.data);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> deleteRangeForDeliveryProcess({
    required List<DeliveryProcessModel> deliveryProcessList,
  }) async {
    // TODO: implement deleteRangeForDeliveryProcess
    try {
      var response = await DioHelper.putListData(
        url: EndPoints.deleteRangeForDeliveryProcess,
        // token: Constants.token,
        data: deliveryProcessList.map((e) => e.toJson()).toList(),
      );

      if (response.statusCode == 200) {
        return Right(deliveryProcessList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllDeliveredForDeliveryProcess() =>
      _getRepresentativeAssignments(completed: true);

  @override
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllDeliveryProcess() async {
    // TODO: implement getAllDeliveryProcess
    List<DeliveryProcessModel> getDeliveryProcessList = [];
    var response = await DioHelper.getData(
      url: EndPoints.getAllDeliveryProcess,
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var deliveryProcess in response.data) {
          getDeliveryProcessList.add(
            DeliveryProcessModel.fromJson(deliveryProcess),
          );
        }
        return Right(getDeliveryProcessList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllDeliveryProcessForCurrentUser() async {
    // TODO: implement getAllDeliveryProcessForCurrentUser
    List<DeliveryProcessModel> getDeliveryProcessForCurrentUserList = [];
    var response = await DioHelper.getData(
      url: EndPoints.getAllDeliveryProcessForCurrentUser,
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var address in response.data) {
          getDeliveryProcessForCurrentUserList.add(
            DeliveryProcessModel.fromJson(address),
          );
        }
        return Right(getDeliveryProcessForCurrentUserList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllPaginatedDeliveryProcess({
    required int pageSize,
    required int pageNumber,
    required String filter,
  }) async {
    // TODO: implement getAllPaginatedDeliveryProcess
    List<DeliveryProcessModel> getAllPaginatedDeliveryProcessList = [];
    var response = await DioHelper.getData(
      url:
          '${EndPoints.getAllPaginatedDeliveryProcess}filter=$filter&page=$pageNumber&pageSize=$pageSize',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getAllPaginatedDeliveryProcessList.add(
            DeliveryProcessModel.fromJson(branch),
          );
        }
        return Right(getAllPaginatedDeliveryProcessList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllRunningDeliveryForDeliveryProcessForCurrentUser() =>
      _getRepresentativeAssignments(completed: false);

  Future<Either<Failure, List<DeliveryProcessModel>>>
  _getRepresentativeAssignments({required bool completed}) async {
    try {
      // Whole-order "Delivered" omits tasks completed early at the laundry.
      // Use only this user's assignments, then classify by Order workflow.
      final result = await getAllDeliveryProcessForCurrentUser();
      return await result.fold(
        (failure) async => Left<Failure, List<DeliveryProcessModel>>(failure),
        (assignments) async {
          final classified = <DeliveryProcessModel>[];
          // Bound concurrent detail reads when older list responses omit Order.
          const detailBatchSize = 6;
          for (
            var offset = 0;
            offset < assignments.length;
            offset += detailBatchSize
          ) {
            final batch = assignments.skip(offset).take(detailBatchSize);
            final hydrated = await Future.wait(batch.map(_hydrateWorkflow));
            for (final item in hydrated) {
              final failure = item.fold<Failure?>(
                (value) => value,
                (_) => null,
              );
              if (failure != null) {
                return Left<Failure, List<DeliveryProcessModel>>(failure);
              }
              final assignment = item.getOrElse(
                () => throw StateError('Missing assignment'),
              );
              final order = assignment.order;
              if (assignment.isCancelled == true ||
                  order?.isCancelled == true) {
                continue;
              }
              if (order?.receiptAndDeliveryMethods == null ||
                  order?.trackingStatus == null) {
                return Left<Failure, List<DeliveryProcessModel>>(
                  ServerFailure('Order workflow details are unavailable.'),
                );
              }
              final matches =
                  completed
                      ? RepresentativeOrderFlowPolicy.isRepresentativeTaskCompleted(
                        method: order!.receiptAndDeliveryMethods,
                        trackingStatus: order.trackingStatus,
                      )
                      : RepresentativeOrderFlowPolicy.isActive(
                        method: order!.receiptAndDeliveryMethods,
                        trackingStatus: order.trackingStatus,
                      );
              if (matches) classified.add(assignment);
            }
          }
          return Right<Failure, List<DeliveryProcessModel>>(classified);
        },
      );
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioError(error));
    } catch (_) {
      return Left(ServerFailure('Unable to load representative orders.'));
    }
  }

  Future<Either<Failure, DeliveryProcessModel>> _hydrateWorkflow(
    DeliveryProcessModel assignment,
  ) async {
    if (assignment.isCancelled == true ||
        (assignment.order?.receiptAndDeliveryMethods != null &&
            assignment.order?.trackingStatus != null)) {
      return Right(assignment);
    }
    final id = assignment.id;
    if (id == null) {
      return Left(ServerFailure('Order workflow details are unavailable.'));
    }
    final result = await getDeliveryProcessWithOrderDetails(
      deliveryProcessId: id,
    );
    return result.map((details) {
      assignment.order = details.order;
      assignment.isCancelled = details.isCancelled ?? assignment.isCancelled;
      return assignment;
    });
  }

  @override
  Future<Either<Failure, DeliveryProcessWithOrderDetailsMODEL>>
  getDeliveryProcessWithOrderDetails({required int deliveryProcessId}) async {
    try {
      final response = await DioHelper.getData(
        url:
            '${EndPoints.getDeliveryProcessWithOrderDetails}$deliveryProcessId',
      );
      if (response.statusCode == 200) {
        return Right(
          DeliveryProcessWithOrderDetailsMODEL.fromJson(response.data),
        );
      }
      return Left(ServerFailure('Unable to load order details.'));
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioError(error));
    } catch (_) {
      return Left(ServerFailure('Unable to load order details.'));
    }
  }

  @override
  Future<Either<Failure, DeliveryProcessModel>> getDeliveryProcessById({
    required int deliveryProcessId,
  }) async {
    // TODO: implement getDeliveryProcessById
    DeliveryProcessModel deliveryProcessModel;
    var response = await DioHelper.getData(
      url: '${EndPoints.getDeliveryProcessById}$deliveryProcessId',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        deliveryProcessModel = DeliveryProcessModel.fromJson(response.data);
        return Right(deliveryProcessModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, int>> getDeliveryProcessCount({
    required String filter,
  }) async {
    // TODO: implement getDeliveryProcessCount
    var response = await DioHelper.getData(
      url: '${EndPoints.getDeliveryProcessCount}filter=$filter',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        return Right(response.data);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertDeliveryProcess({
    required DeliveryProcessModel deliveryProcessModel,
  }) async {
    // TODO: implement insertDeliveryProcess
    var response = await DioHelper.postData(
      url: EndPoints.insertDeliveryProcess,
      data: deliveryProcessModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(deliveryProcessModel);
        return const Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, DeliveryProcessModel>>
  insertDeliveryProcessAndReturnId({
    required DeliveryProcessModel insertDeliveryProcessModel,
  }) async {
    // TODO: implement insertDeliveryProcessAndReturnId
    var response = await DioHelper.postData(
      url: EndPoints.insertAddressAndReturnId,
      data: insertDeliveryProcessModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        final DeliveryProcessModel returnedModel =
            DeliveryProcessModel.fromJson(response.data); // ✅ HERE

        print('Returned deliveryProcessId: ${returnedModel.id}');

        return Right(returnedModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DeliveryProcessModel>>
  insertDeliveryProcessAndReturnIdForCurrentUser({
    required DeliveryProcessModel insertDeliveryProcessModel,
  }) async {
    // TODO: implement insertDeliveryProcessAndReturnIdForCurrentUser
    var response = await DioHelper.postData(
      url: EndPoints.insertDeliveryProcessAndReturnIdForCurrentUser,
      data: insertDeliveryProcessModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        final DeliveryProcessModel returnedModel =
            DeliveryProcessModel.fromJson(response.data); // ✅ HERE

        print('Returned deliveryProcessId: ${returnedModel.id}');

        return Right(returnedModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> insertDeliveryProcessForCurrentUser({
    required DeliveryProcessModel deliveryProcessModel,
  }) async {
    try {
      final orderId = deliveryProcessModel.orderId;
      if (orderId == null || orderId <= 0) {
        return Left(ServerFailure('Invalid order id.'));
      }
      final orderResponse = await DioHelper.getData(
        url: '${EndPoints.getOrderById}$orderId',
      );
      if (orderResponse.statusCode != 200) {
        return Left(ServerFailure('Unable to load order details.'));
      }
      final order = OrderModel.fromJson(orderResponse.data);
      if (!RepresentativeOrderFlowPolicy.canAcceptOrder(
        method: order.receiptAndDeliveryMethods,
        trackingStatus: order.trackingStatus,
        isCancelled: order.isCancelled == true,
      )) {
        return Left(
          ServerFailure('This order cannot be accepted at its current stage.'),
        );
      }
      final response = await DioHelper.postData(
        url: EndPoints.insertDeliveryProcessForCurrentUser,
        data: deliveryProcessModel.toInsertForCurrentUserJson(),
      );

      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(
          ServerFailure.fromResponse(response.statusCode ?? 0, response.data),
        );
      }
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> updateDeliveryProcess({
    required DeliveryProcessModel deliveryProcessUpdateInputModel,
  }) async {
    // TODO: implement updateDeliveryProcess
    var response = await DioHelper.putData(
      url: EndPoints.updateDeliveryProcess,
      data: deliveryProcessUpdateInputModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(response.data['message']);
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>>
  getAllOrderForRepresentative() async {
    // TODO: implement getAllOrderForRepresentative
    List<OrderModel> getOrderForRepresentativeListForCurrentUser = [];
    var response = await DioHelper.getData(
      url: EndPoints.getOrdersForRepresentative,
      // فلتر New يرجّع الطلبات المتاحة للقبول فقط (اللي لسه مفيش مندوب
      // مسؤول عنها). ده يمنع إن الطلب يفضل ظاهر في "الطلبات النشطة"
      // بعد ما المندوب يقبله، ويبقى موجود في "طلباتي" بس.
      queryParameters: const {'filter': 'New'},
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var order in response.data) {
          getOrderForRepresentativeListForCurrentUser.add(
            OrderModel.fromJson(order),
          );
        }
        return Right(
          getOrderForRepresentativeListForCurrentUser
              .where(
                // قائمة "الطلبات النشطة" تعرض فقط الطلبات المتاحة للقبول.
                // بمجرد قبول المندوب للطلب يخرج من هذه القائمة ويظهر في "طلباتي" فقط.
                (order) => RepresentativeOrderFlowPolicy.canAcceptOrder(
                  method: order.receiptAndDeliveryMethods,
                  trackingStatus: order.trackingStatus,
                  isCancelled: order.isCancelled == true,
                ),
              )
              .toList(),
        );
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> cancelDeliveryProcess({
    required int deliveryProcessId,
  }) async {
    // TODO: implement cancelDeliveryProcess
    var response = await DioHelper.putData(
      url: '${EndPoints.cancelDeliveryProcess}$deliveryProcessId',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        // clientByIdModel = ClientByIdModel.fromJson(response.data);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, DeliveryProcessModel>> getDeliveryProcessByOrderId({
    required int orderId,
  }) async {
    DeliveryProcessModel deliveryProcessModel;
    var response = await DioHelper.getData(
      url: '${EndPoints.getDeliveryProcessByOrderId}$orderId',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        deliveryProcessModel = DeliveryProcessModel.fromJson(response.data);
        return Right(deliveryProcessModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  Future<Either<Failure, String>> uploadDeliveryImage({
    required File image,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(image.path),
      });

      final response = await DioHelper.postFormData(
        url: "${EndPoints.baseUrl}OrderDeliveryImage/UploadImage",
        data: formData,
      );
      if (response.statusCode == 200) {
        final fileName = response.data.toString().trim();

        final url = "${EndPoints.fileBaseUrl}$fileName";
        print("FULL OrderDeliveryImage URL: $url");

        return Right(url);
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Upload failed"));
      }
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> uploadReceiptImage({required File image})
  // TODO: implement uploadReceiptImage
  async {
    try {
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(image.path),
      });

      final response = await DioHelper.postFormData(
        url: "${EndPoints.baseUrl}OrderReceiptImage/UploadImage",
        data: formData,
      );
      if (response.statusCode == 200) {
        final fileName = response.data.toString().trim();

        final url = "${EndPoints.fileBaseUrl}$fileName";
        print("FULL ReceiptImage URL: $url");
        return Right(url);
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Upload failed"));
      }
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deliveredDeliveryProcessToClient({
    required int deliveryProcessId,
    required List<String> images,
  }) => _performRepresentativeAction(
    deliveryProcessId: deliveryProcessId,
    action: RepresentativeOrderAction.deliverToCustomer,
    send:
        () => DioHelper.putImagesList(
          url:
              '${EndPoints.deliveredDeliveryProcessToClient}$deliveryProcessId',
          data: images,
        ),
  );

  @override
  Future<Either<Failure, void>> deliveredDeliveryProcessToLaundry({
    required int deliveryProcessId,
  }) => _performRepresentativeAction(
    deliveryProcessId: deliveryProcessId,
    action: RepresentativeOrderAction.deliverToLaundry,
    send:
        () => DioHelper.putData(
          url:
              '${EndPoints.deliveredDeliveryProcessToLaundry}$deliveryProcessId',
        ),
  );

  @override
  Future<Either<Failure, void>> pickedDeliveryProcessFromClient({
    required int deliveryProcessId,
    required List<String> images,
  }) => _performRepresentativeAction(
    deliveryProcessId: deliveryProcessId,
    action: RepresentativeOrderAction.pickupFromCustomer,
    send:
        () => DioHelper.putImagesList(
          url: '${EndPoints.pickedDeliveryProcessFromClient}$deliveryProcessId',
          data: images,
        ),
  );

  @override
  Future<Either<Failure, void>> pickedDeliveryProcessFromLaundry({
    required int deliveryProcessId,
  }) => _performRepresentativeAction(
    deliveryProcessId: deliveryProcessId,
    action: RepresentativeOrderAction.pickupFromLaundry,
    send:
        () => DioHelper.putData(
          url:
              '${EndPoints.pickedDeliveryProcessFromLaundry}$deliveryProcessId',
        ),
  );

  /// Re-read authoritative order values immediately before every mutation.
  /// This also protects calls originating outside TrackingActions. The server
  /// must enforce the same rule atomically to protect against concurrent updates.
  Future<Either<Failure, void>> _performRepresentativeAction({
    required int deliveryProcessId,
    required RepresentativeOrderAction action,
    required Future<Response<dynamic>> Function() send,
  }) async {
    try {
      final result = await getDeliveryProcessWithOrderDetails(
        deliveryProcessId: deliveryProcessId,
      );
      return await result.fold((failure) async => Left<Failure, void>(failure), (
        details,
      ) async {
        final order = details.order;
        if (!RepresentativeOrderFlowPolicy.canPerform(
          action: action,
          method: order?.receiptAndDeliveryMethods,
          trackingStatus: order?.trackingStatus,
          isCancelled:
              details.isCancelled == true || order?.isCancelled == true,
        )) {
          return Left<Failure, void>(
            ServerFailure(
              'This action is not allowed for the order type and tracking status.',
            ),
          );
        }
        final response = await send();
        if (response.statusCode == 200) return const Right<Failure, void>(null);
        return Left<Failure, void>(
          ServerFailure('Unable to update the order.'),
        );
      });
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioError(error));
    } catch (_) {
      return Left(ServerFailure('Unable to update the order.'));
    }
  }

  @override
  Future<Either<Failure, void>> insertOrderDeliveryImage({
    required OrderDeliveryImageModel orderDeliveryImageModel,
  }) async {
    // TODO: implement insertOrderDeliveryImage
    var response = await DioHelper.postData(
      url: EndPoints.insertOrderDeliveryImage,
      data: orderDeliveryImageModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(orderDeliveryImageModel);
        return const Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertOrderReceiptImage({
    required OrderReceiptImageModel orderReceiptImageModel,
  }) async {
    // TODO: implement insertOrderReceiptImage
    var response = await DioHelper.postData(
      url: EndPoints.insertOrderReceiptImage,
      data: orderReceiptImageModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(orderReceiptImageModel);
        return const Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, RepresentativeStaticsModel>>
  getRepresentativeStatics() async {
    // TODO: implement getRepresentativeStatics
    RepresentativeStaticsModel representativeStaticsModel;
    var response = await DioHelper.getData(
      url: '${EndPoints.deliveryRepresentativeStatics}',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        representativeStaticsModel = RepresentativeStaticsModel.fromJson(
          response.data,
        );
        return Right(representativeStaticsModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}

/* @override
  Future<Either<Failure, void>> deleteAddress({required int addressId}) async{
    // TODO: implement deleteAddress
    var response = await DioHelper.putData(
        url: '${EndPoints.deleteAddress}$addressId'
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        // clientByIdModel = ClientByIdModel.fromJson(response.data);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
  /*@override
  Future<Either<Failure, int>> getAddressCount() {
    // TODO: implement getAddressCount
    throw UnimplementedError();
  }
  @override
  Future<Either<Failure, List<AddressModel>>> getAllPaginatedAddress({required int pageSize, required int pageNumber, required String filter}) async{
    // TODO: implement getAllPaginatedAddress
    List<AddressModel>getAllPaginatedAddressList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getAllPaginatedCategories}filter=$filter&page=$pageNumber&pageSize=$pageSize'
      //  , token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var address in response.data) {
          getAllPaginatedAddressList.add(AddressModel.fromJson(address));
        }
        return Right(getAllPaginatedAddressList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/
  @override
  Future<Either<Failure, AddressModel>> getAddressById({required int id}) async{
    // TODO: implement getAddressById
    AddressModel addressModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getAddressById}$id'
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        addressModel = AddressModel.fromJson(response.data);
        return Right(addressModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
  @override
  Future<Either<Failure, List<AddressModel>>> getAllAddress() async{
    // TODO: implement getAllAddress
    List<AddressModel>getAddressList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllAddress
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var address in response.data) {
          getAddressList.add(AddressModel.fromJson(address));
        }
        return Right(getAddressList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertAddress({required AddressModel addressModel}) async{
    // TODO: implement insertAddress
    var response = await DioHelper.postData(
      url: EndPoints.insertAddress,
      data: addressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(addressModel);
        return const Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> updateAddress({required AddressModel addressUpdateInputModel}) async{
    // TODO: implement updateAddress
    var response = await DioHelper.putData(
      url: EndPoints.updateAddress,
      data: addressUpdateInputModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(response.data['message']);
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, AddressModel>> insertAddressAndReturnId({required AddressModel insertAddressModel}) async{
    // TODO: implement insertAddressAndReturnId
    var response = await DioHelper.postData(
      url: EndPoints.insertAddressAndReturnId,
      data: insertAddressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        final AddressModel returnedModel =
        AddressModel.fromJson(response.data); // ✅ HERE

        print('Returned addressId: ${returnedModel.id}');

        return Right(returnedModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AddressModel>>> getAllAddressByCurrentUser() async{
    // TODO: implement getAllAddressByCurrentUser
    List<AddressModel>getAddressByCurrentUserList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllAddressByCurrentUser
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var address in response.data) {
          getAddressByCurrentUserList.add(AddressModel.fromJson(address));
        }
        return Right(getAddressByCurrentUserList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertAddressForCurrentUser({required AddressModel addressModel}) async{
    // TODO: implement insertAddressForCurrentUser
    var response = await DioHelper.postData(
      url: EndPoints.insertAddressForCurrentUser,
      data: addressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(addressModel);
        return const Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, AddressModel>> setAddressMain({required int id}) async{
    // TODO: implement setAddressMain
    AddressModel addressModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.setAddressMain}$id'
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        addressModel = AddressModel.fromJson(response.data);
        return Right(addressModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, AddressModel>> insertAddressAndReturnIdForCurrentUser({required AddressModel insertAddressModel}) async{
    // TODO: implement insertAddressAndReturnIdForCurrentUser
    var response = await DioHelper.postData(
      url: EndPoints.insertAddressAndReturnIdForCurrentUser,
      data: insertAddressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        final AddressModel returnedModel =
        AddressModel.fromJson(response.data); // ✅ HERE

        print('Returned addressId: ${returnedModel.id}');

        return Right(returnedModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
*/
/*@override
  Future<Either<Failure, void>> deleteCategory({required int categoryId}) {
    // TODO: implement deleteCategory
    throw UnimplementedError();
  }
  @override
  Future<Either<Failure, List<CategoryModel>>> getAllCategory() async{
    // TODO: implement getAllCategory
    List<CategoryModel>getCategoryList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllCategories
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var category in response.data) {
          getCategoryList.add(CategoryModel.fromJson(category));
        }
        return Right(getCategoryList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
  @override
  Future<Either<Failure, CategoryModel>> getCategoryById({required int id}) async{
    // TODO: implement getCategoryById
    CategoryModel categoryModel;
    // TODO: implement getCampingGroupById
    var response = await DioHelper.getData(
        url: '${EndPoints.getCategoryById}$id');
    try {
      if (response.statusCode == 200) {
        categoryModel = CategoryModel.fromJson(response.data);
        return Right(categoryModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
  @override
  Future<Either<Failure, int>> getCategoryCount() async{
    // TODO: implement getCategoryCount
    var response = await DioHelper.getData(
        url: EndPoints.getCategoryCount
      //  ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        return Right(response.data);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
  @override
  Future<Either<Failure, List<CategoryModel>>> getAllPaginatedCategory({required int pageSize, required int pageNumber,required String filter}) async{
    // TODO: implement getFilteredCategory
    List<CategoryModel>getAllPaginatedCategoryList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getAllPaginatedCategories}filter=$filter&page=$pageNumber&pageSize=$pageSize'
      //  , token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var exam in response.data) {
          getAllPaginatedCategoryList.add(CategoryModel.fromJson(exam));
        }
        return Right(getAllPaginatedCategoryList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
  @override
  Future<Either<Failure, void>> insertCategory({required CategoryModel categoryModel}) async{
    // TODO: implement insertCategory
    var response = await DioHelper.postData(
      url: EndPoints.insertCategory,
      data: categoryModel.toJson(),
      //  token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(categoryModel);
        return const Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
  @override
  Future<Either<Failure, void>> updateCategory({required CategoryModel categoryUpdateInputModel}) async{
    // TODO: implement updateCategory
    var response = await DioHelper.putData(
      url: EndPoints.updateCategory,
      data: categoryUpdateInputModel.toJson(),
      //   token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(response.data['message']);
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

*/
