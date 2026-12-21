
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class GetAllPaginatedDeliveryProcessState {}
class GetAllPaginatedDeliveryProcessInitial extends GetAllPaginatedDeliveryProcessState {}
class GetAllPaginatedDeliveryProcessLoading extends GetAllPaginatedDeliveryProcessState {}
class GetAllPaginatedDeliveryProcessSuccess extends GetAllPaginatedDeliveryProcessState {
  List<DeliveryProcessModel>getAllPaginatedDeliveryProcessList;
  GetAllPaginatedDeliveryProcessSuccess({required this.getAllPaginatedDeliveryProcessList});
}
class  GetAllPaginatedDeliveryProcessLoadMore extends GetAllPaginatedDeliveryProcessState {
  GetAllPaginatedDeliveryProcessLoadMore();
}
class GetAllPaginatedDeliveryProcessFailure extends GetAllPaginatedDeliveryProcessState {
  final String errMessage;
  GetAllPaginatedDeliveryProcessFailure({required this.errMessage});
}

