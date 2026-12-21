
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class GetAllDeliveryProcessByCurrentUserState {}
class GetAllDeliveryProcessByCurrentUserInitial extends GetAllDeliveryProcessByCurrentUserState {}
class GetAllDeliveryProcessByCurrentUserLoading extends GetAllDeliveryProcessByCurrentUserState {}
class GetAllDeliveryProcessByCurrentUserSuccess extends GetAllDeliveryProcessByCurrentUserState {
  List<DeliveryProcessModel>deliveryProcessList;
  GetAllDeliveryProcessByCurrentUserSuccess({required this.deliveryProcessList});
}
class GetAllDeliveryProcessByCurrentUserFailure extends GetAllDeliveryProcessByCurrentUserState {
  final String errMessage;
  GetAllDeliveryProcessByCurrentUserFailure({required this.errMessage});
}