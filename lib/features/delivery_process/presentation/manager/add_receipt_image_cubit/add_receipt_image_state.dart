abstract class InsertOrderReceiptImageState{}
class InsertOrderReceiptImageInitial extends InsertOrderReceiptImageState{}
class InsertOrderReceiptImageLoading extends InsertOrderReceiptImageState{}
class InsertOrderReceiptImageSuccess extends InsertOrderReceiptImageState{}
class InsertOrderReceiptImageFailure extends InsertOrderReceiptImageState{
  final String errMessage;
  InsertOrderReceiptImageFailure({required this.errMessage});
}
