import '../../../../branch_service/data/models/branch_service_model.dart';
import '../../../data/models/get_order_model_for_current_user.dart';
import '../../../data/models/order_model.dart';
abstract class GetAllOrderForCurrentUserState {}
class GetAllOrderForCurrentUserInitial extends GetAllOrderForCurrentUserState {}
class GetAllOrderForCurrentUserLoading extends GetAllOrderForCurrentUserState {}
class GetAllOrderForCurrentUserSuccess extends GetAllOrderForCurrentUserState {
  List<GetOrderModelForCurrentUser>orderList;
  GetAllOrderForCurrentUserSuccess({required this.orderList});
}
class GetAllOrderForCurrentUserFailure extends GetAllOrderForCurrentUserState {
  final String errMessage;
  GetAllOrderForCurrentUserFailure({required this.errMessage});
}