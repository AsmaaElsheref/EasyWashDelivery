abstract class InsertDeliveryProcessState{}
class InsertDeliveryProcessInitial extends InsertDeliveryProcessState{}
class InsertDeliveryProcessLoading extends InsertDeliveryProcessState{}
class InsertDeliveryProcessSuccess extends InsertDeliveryProcessState{}
class InsertDeliveryProcessFailure extends InsertDeliveryProcessState{
  final String errMessage;
  InsertDeliveryProcessFailure({required this.errMessage});
}
