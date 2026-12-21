import '../../../../branch_service/data/models/branch_service_model.dart';
import '../../../data/models/order_model.dart';
abstract class GetAllOrderItemByOrderIdState {}
class GetAllOrderItemByOrderIdInitial extends GetAllOrderItemByOrderIdState {}
class GetAllOrderItemByOrderIdLoading extends GetAllOrderItemByOrderIdState {}
class GetAllOrderItemByOrderIdSuccess extends GetAllOrderItemByOrderIdState {
  List<OrderItems>orderList;
  GetAllOrderItemByOrderIdSuccess({required this.orderList});
}
class GetAllOrderItemByOrderIdFailure extends GetAllOrderItemByOrderIdState {
  final String errMessage;
  GetAllOrderItemByOrderIdFailure({required this.errMessage});
}