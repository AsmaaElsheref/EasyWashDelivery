
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class GetAllDeliveryProcessState {}
class GetAllDeliveryProcessInitial extends GetAllDeliveryProcessState {}
class GetAllDeliveryProcessLoading extends GetAllDeliveryProcessState {}
class GetAllDeliveryProcessSuccess extends GetAllDeliveryProcessState {
  List<DeliveryProcessModel>deliveryProcessList;
  GetAllDeliveryProcessSuccess({required this.deliveryProcessList});
}
class GetAllDeliveryProcessFailure extends GetAllDeliveryProcessState {
  final String errMessage;
  GetAllDeliveryProcessFailure({required this.errMessage});
}