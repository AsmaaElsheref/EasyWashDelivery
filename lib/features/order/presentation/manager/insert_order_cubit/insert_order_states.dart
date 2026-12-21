abstract class InsertOrderState{}
class InsertOrderInitial extends InsertOrderState{}
class InsertOrderLoading extends InsertOrderState{}
class InsertOrderSuccess extends InsertOrderState{}
class InsertOrderFailure extends InsertOrderState{
  final String errMessage;
  InsertOrderFailure({required this.errMessage});
}
