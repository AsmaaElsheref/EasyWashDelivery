abstract class UpdateOrderState{}
class UpdateOrderInitial extends UpdateOrderState{}
class UpdateOrderLoading extends UpdateOrderState{}
class UpdateOrderSuccess extends UpdateOrderState{

}
class UpdateOrderFailure extends UpdateOrderState{
  final String errMessage;
  UpdateOrderFailure({required this.errMessage});
}