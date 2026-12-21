abstract class InsertOrderDeliveryImageState{}
class InsertOrderDeliveryImageInitial extends InsertOrderDeliveryImageState{}
class InsertOrderDeliveryImageLoading extends InsertOrderDeliveryImageState{}
class InsertOrderDeliveryImageSuccess extends InsertOrderDeliveryImageState{}
class  InsertOrderDeliveryImageFailure extends InsertOrderDeliveryImageState{
  final String errMessage;
  InsertOrderDeliveryImageFailure({required this.errMessage});
}
