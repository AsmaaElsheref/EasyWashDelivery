abstract class UpdateDeliveryProcessState{}
class UpdateDeliveryProcessInitial extends UpdateDeliveryProcessState{}
class UpdateDeliveryProcessLoading extends UpdateDeliveryProcessState{}
class UpdateDeliveryProcessSuccess extends UpdateDeliveryProcessState{

}
class UpdateDeliveryProcessFailure extends UpdateDeliveryProcessState{
  final String errMessage;
  UpdateDeliveryProcessFailure({required this.errMessage});
}