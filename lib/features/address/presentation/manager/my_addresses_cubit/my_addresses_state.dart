
import '../../../data/models/address_model.dart';

abstract class GetAllAddressByCurrentUserState {}
class GetAllAddressByCurrentUserInitial extends GetAllAddressByCurrentUserState {}
class GetAllAddressByCurrentUserLoading extends GetAllAddressByCurrentUserState {}
class GetAllAddressByCurrentUserSuccess extends GetAllAddressByCurrentUserState {
  List<AddressModel>addressList;
  GetAllAddressByCurrentUserSuccess({required this.addressList});
}
class GetAllAddressByCurrentUserFailure extends GetAllAddressByCurrentUserState {
  final String errMessage;
  GetAllAddressByCurrentUserFailure({required this.errMessage});
}