

import '../../../data/models/address_model.dart';

abstract class InsertAddressAndReturnIdForCurrentUserState{}
class InsertAddressAndReturnIdForCurrentUserInitial extends InsertAddressAndReturnIdForCurrentUserState{}
class InsertAddressAndReturnIdForCurrentUserLoading extends InsertAddressAndReturnIdForCurrentUserState{}
class InsertAddressAndReturnIdForCurrentUserSuccess extends InsertAddressAndReturnIdForCurrentUserState{
  final AddressModel addressModel;

  InsertAddressAndReturnIdForCurrentUserSuccess({required this.addressModel});
}
class InsertAddressAndReturnIdForCurrentUserFailure extends InsertAddressAndReturnIdForCurrentUserState{
  final String errMessage;
  InsertAddressAndReturnIdForCurrentUserFailure({required this.errMessage});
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