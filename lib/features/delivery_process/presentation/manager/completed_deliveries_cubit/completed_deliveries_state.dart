
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class GetAllDeliveredForDeliveryProcessState {}
class GetAllDeliveredForDeliveryProcessInitial extends GetAllDeliveredForDeliveryProcessState {}
class GetAllDeliveredForDeliveryProcessLoading extends GetAllDeliveredForDeliveryProcessState {}
class GetAllDeliveredForDeliveryProcessSuccess extends GetAllDeliveredForDeliveryProcessState {
  List<DeliveryProcessModel>deliveredForDeliveryProcessList;
  GetAllDeliveredForDeliveryProcessSuccess({required this.deliveredForDeliveryProcessList});
}
class GetAllDeliveredForDeliveryProcessFailure extends GetAllDeliveredForDeliveryProcessState {
  final String errMessage;
  GetAllDeliveredForDeliveryProcessFailure({required this.errMessage});
}