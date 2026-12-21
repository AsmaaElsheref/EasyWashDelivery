


import '../../../data/models/order_model.dart';
abstract class GetOrderByIdState{}
class GetOrderByIdInitial extends GetOrderByIdState{}
class GetOrderByIdLoading extends GetOrderByIdState{}
class GetOrderByIdSuccess extends  GetOrderByIdState{
  final OrderModel orderByIDModel ;
  GetOrderByIdSuccess({required this.orderByIDModel});
}
class GetOrderByIdFailure extends GetOrderByIdState{
  final String errMessage;
  GetOrderByIdFailure({required this.errMessage});
}