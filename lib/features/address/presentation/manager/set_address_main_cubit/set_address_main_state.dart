
import '../../../data/models/address_model.dart';

abstract class SetAddressMainState{}
class SetAddressMainInitial extends SetAddressMainState{}
class SetAddressMainLoading extends SetAddressMainState{}
class SetAddressMainSuccess extends  SetAddressMainState{
  final AddressModel addressMain ;
  SetAddressMainSuccess({required this.addressMain});
}
class SetAddressMainFailure extends SetAddressMainState{
  final String errMessage;
  SetAddressMainFailure({required this.errMessage});
}