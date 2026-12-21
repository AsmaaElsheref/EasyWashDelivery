abstract class InsertAddressState{}
class InsertAddressInitial extends InsertAddressState{}
class InsertAddressLoading extends InsertAddressState{}
class InsertAddressSuccess extends InsertAddressState{}
class InsertAddressFailure extends InsertAddressState{
  final String errMessage;
  InsertAddressFailure({required this.errMessage});
}
