import '../../../../branch_service/data/models/branch_service_model.dart';
import '../../../data/models/order_model.dart';
abstract class GetAllOrderState {}
class GetAllOrderInitial extends GetAllOrderState {}
class GetAllOrderLoading extends GetAllOrderState {}
class GetAllOrderSuccess extends GetAllOrderState {
  List<OrderModel>orderList;
  GetAllOrderSuccess({required this.orderList});
}
class GetAllOrderFailure extends GetAllOrderState {
  final String errMessage;
  GetAllOrderFailure({required this.errMessage});
}