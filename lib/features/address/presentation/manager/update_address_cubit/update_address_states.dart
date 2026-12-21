abstract class UpdateAddressState{}
class UpdateAddressInitial extends UpdateAddressState{}
class UpdateAddressLoading extends UpdateAddressState{}
class UpdateAddressSuccess extends UpdateAddressState{

}
class UpdateAddressFailure extends UpdateAddressState{
  final String errMessage;
  UpdateAddressFailure({required this.errMessage});
}