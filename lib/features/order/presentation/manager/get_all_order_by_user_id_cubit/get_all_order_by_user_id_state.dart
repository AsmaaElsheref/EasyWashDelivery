import '../../../../branch_service/data/models/branch_service_model.dart';
import '../../../data/models/order_model.dart';
abstract class GetAllOrderByUserIdState {}
class GetAllOrderByUserIdInitial extends GetAllOrderByUserIdState {}
class GetAllOrderByUserIdLoading extends GetAllOrderByUserIdState {}
class GetAllOrderByUserIdSuccess extends GetAllOrderByUserIdState {
  List<OrderModel>orderList;
  GetAllOrderByUserIdSuccess({required this.orderList});
}
class GetAllOrderByUserIdFailure extends GetAllOrderByUserIdState {
  final String errMessage;
  GetAllOrderByUserIdFailure({required this.errMessage});
}