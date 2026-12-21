
import '../../../data/models/address_model.dart';

abstract class InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdInitial extends InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdLoading extends InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdSuccess extends InsertAddressAndReturnIdState{
  final AddressModel addressModel;

  InsertAddressAndReturnIdSuccess({required this.addressModel});
}
class InsertAddressAndReturnIdFailure extends InsertAddressAndReturnIdState{
  final String errMessage;
  InsertAddressAndReturnIdFailure({required this.errMessage});
}
/*abstract class InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdInitial extends InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdLoading extends InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdSuccess extends InsertAddressAndReturnIdState {
  final int addressId;

  InsertAddressAndReturnIdSuccess({required this.addressId});
}
class InsertAddressAndReturnIdFailure extends InsertAddressAndReturnIdState{
  final String errMessage;
  InsertAddressAndReturnIdFailure({required this.errMessage});
}*/