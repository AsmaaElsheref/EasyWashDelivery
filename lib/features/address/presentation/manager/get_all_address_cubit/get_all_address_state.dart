
import '../../../data/models/address_model.dart';

abstract class GetAllAddressState {}
class GetAllAddressInitial extends GetAllAddressState {}
class GetAllAddressLoading extends GetAllAddressState {}
class GetAllAddressSuccess extends GetAllAddressState {
  List<AddressModel>addressList;
  GetAllAddressSuccess({required this.addressList});
}
class GetAllAddressFailure extends GetAllAddressState {
  final String errMessage;
  GetAllAddressFailure({required this.errMessage});
}