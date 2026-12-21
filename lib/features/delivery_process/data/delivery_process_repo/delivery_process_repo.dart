import 'dart:io';

import 'package:app/features/delivery_process/data/models/order_delivery_image_model.dart';
import 'package:app/features/delivery_process/data/models/order_receipt_image_model.dart';
import 'package:app/features/delivery_process/data/models/order_with_details_model.dart';
import 'package:app/features/delivery_process/data/models/representive_statics_model.dart';
import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failures.dart';
import '../../../order/data/models/order_model.dart';
import '../models/delivery_process_model.dart';
import '../models/order_for_representive_model.dart';
import '../models/order_model.dart';

abstract class DeliveryProcessRepo {
  //   static const getAllDeliveryProcess ='DeliveryProcess/GetAll';
  Future<Either<Failure, List<DeliveryProcessModel>>> getAllDeliveryProcess();
  //  static const getAllDeliveredForDeliveryProcess ='DeliveryProcess/GetAllDelivered';
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllDeliveredForDeliveryProcess();
  Future<Either<Failure, List<OrderModel>>> getAllOrderForRepresentative();
  // static const getAllDeliveryProcessForCurrentUser ='DeliveryProcess/GetAllForCurrentUser';
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllDeliveryProcessForCurrentUser();
  // static const getAllRunningDeliveryForDeliveryProcess ='DeliveryProcess/GetAllRunningDeliveries';
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllRunningDeliveryForDeliveryProcessForCurrentUser();
  // static const getDeliveryProcessById ='DeliveryProcess/GetById/';
  Future<Either<Failure, DeliveryProcessModel>> getDeliveryProcessById({
    required int deliveryProcessId,
  });

  // static const getDeliveryProcessByOrderId ='DeliveryProcess/GetByOrder/';
  Future<Either<Failure, DeliveryProcessModel>> getDeliveryProcessByOrderId({
    required int orderId,
  });
  //  static const getDeliveryProcessWithOrderDetails ='DeliveryProcess/GetWithOrderDetails/';
  Future<Either<Failure, DeliveryProcessWithOrderDetailsMODEL>>
  getDeliveryProcessWithOrderDetails({required int deliveryProcessId});
  Future<Either<Failure, RepresentativeStaticsModel>>
  getRepresentativeStatics();
  // static const getDeliveryProcessCount ='DeliveryProcess/GetCount?'; // filter=s
  Future<Either<Failure, int>> getDeliveryProcessCount({
    required String filter,
  });
  //  static const getAllPaginatedDeliveryProcess = 'DeliveryProcess/GetAllPaginated?'; // pageSize=1&pageNumber=2&filter=s
  Future<Either<Failure, List<DeliveryProcessModel>>>
  getAllPaginatedDeliveryProcess({
    required int pageSize,
    required int pageNumber,
    required String filter,
  });
  // static const insertDeliveryProcess = 'DeliveryProcess/Insert';
  Future<Either<Failure, void>> insertDeliveryProcess({
    required DeliveryProcessModel deliveryProcessModel,
  });
  // cancelDeliveryProcess
  Future<Either<Failure, void>> cancelDeliveryProcess({
    required int deliveryProcessId,
  });
  //   static const updateDeliveryProcess = 'DeliveryProcess/Update';
  Future<Either<Failure, void>> updateDeliveryProcess({
    required DeliveryProcessModel deliveryProcessUpdateInputModel,
  });
  //   static const deleteDeliveryProcess ='DeliveryProcess/Delete/';
  Future<Either<Failure, void>> deleteDeliveryProcess({
    required int deliveryProcessId,
  });
  Future<Either<Failure, void>> deliveredDeliveryProcessToLaundry({
    required int deliveryProcessId,
  });
  Future<Either<Failure, void>> deliveredDeliveryProcessToClient({
    required int deliveryProcessId,
    required List<String> images,
  });
  // Future<Either<Failure,void>>deliveredDeliveryProcessToClient({required int deliveryProcessId});
  Future<Either<Failure, void>> pickedDeliveryProcessFromClient({
    required int deliveryProcessId,
    required List<String> images,
  });
  Future<Either<Failure, void>> pickedDeliveryProcessFromLaundry({
    required int deliveryProcessId,
  });
  //  static const insertDeliveryProcessForCurrentUser = 'DeliveryProcess/InsertForCurrentUser';
  Future<Either<Failure, void>> insertDeliveryProcessForCurrentUser({
    required DeliveryProcessModel deliveryProcessModel,
  });
  //  static const insertDeliveryProcessAndReturnIdForCurrentUser = 'DeliveryProcess/InsertForCurrentUserAndReturnId';
  Future<Either<Failure, DeliveryProcessModel>>
  insertDeliveryProcessAndReturnIdForCurrentUser({
    required DeliveryProcessModel insertDeliveryProcessModel,
  });
  Future<Either<Failure, String>> uploadDeliveryImage({required File image});
  Future<Either<Failure, String>> uploadReceiptImage({required File image});
  Future<Either<Failure, void>> insertOrderDeliveryImage({
    required OrderDeliveryImageModel orderDeliveryImageModel,
  });
  Future<Either<Failure, void>> insertOrderReceiptImage({
    required OrderReceiptImageModel orderReceiptImageModel,
  });
  // setAddressMain
  /* Future<Either<Failure,int>>getAddressCount();
  Future<Either<Failure,List<AddressModel>>>getAllPaginatedAddress({required int pageSize,required int pageNumber,required String filter});*/
  // static const  insertDeliveryProcessAndReturnId ='DeliveryProcess/InsertAndReturnId';
  Future<Either<Failure, DeliveryProcessModel>>
  insertDeliveryProcessAndReturnId({
    required DeliveryProcessModel insertDeliveryProcessModel,
  });
  // static const deleteRangeForDeliveryProcess ='DeliveryProcess/DeleteRange';
  Future<Either<Failure, void>> deleteRangeForDeliveryProcess({
    required List<DeliveryProcessModel> deliveryProcessList,
  });

  /// Add These EndPoint Later
  /*static const deliveredDeliveryProcessToLaundry='DeliveryProcess/DeliveredToLaundry/';
  static const deliveredDeliveryProcessToClient ='DeliveryProcess/DeliveredToClient/';
  static const pickedDeliveryProcessFromClient ='DeliveryProcess/PickedFromClient/';
  static const pickedDeliveryProcessFromLaundry='DeliveryProcess/PickedFromLaundry/';*/
  // static const  insertDeliveryProcessAndReturnId ='DeliveryProcess/InsertAndReturnId';
}
