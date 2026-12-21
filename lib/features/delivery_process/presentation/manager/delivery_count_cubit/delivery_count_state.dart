abstract class GetDeliveryProcessCountState {}

class GetDeliveryProcessCountInitial extends GetDeliveryProcessCountState {}

class GetDeliveryProcessCountLoading extends GetDeliveryProcessCountState {}

class GetDeliveryProcessCountSuccess extends GetDeliveryProcessCountState {
  int deliveryProcessCount;
  GetDeliveryProcessCountSuccess({required this.deliveryProcessCount});
}

class GetDeliveryProcessCountFailure extends GetDeliveryProcessCountState {
  final String errMessage;
  GetDeliveryProcessCountFailure({required this.errMessage});
}
