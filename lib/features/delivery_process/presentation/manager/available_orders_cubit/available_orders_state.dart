
import '../../../../order/data/models/order_model.dart';
import '../../../data/models/order_for_representive_model.dart';
import '../../../data/models/order_model.dart';
abstract class GetAllOrderForRepresentiveForCurrentUserState {}
class GetAllOrderForRepresentiveForCurrentUserInitial extends GetAllOrderForRepresentiveForCurrentUserState {}
class GetAllOrderForRepresentiveForCurrentUserLoading extends GetAllOrderForRepresentiveForCurrentUserState {}
class GetAllOrderForRepresentiveForCurrentUserSuccess extends GetAllOrderForRepresentiveForCurrentUserState {
  List<OrderModel>orderList;
  GetAllOrderForRepresentiveForCurrentUserSuccess({required this.orderList});
}
class GetAllOrderForRepresentiveForCurrentUserFailure extends GetAllOrderForRepresentiveForCurrentUserState {
  final String errMessage;
  GetAllOrderForRepresentiveForCurrentUserFailure({required this.errMessage});
}