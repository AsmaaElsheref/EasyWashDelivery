import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../models/address_model.dart';

abstract class AddressRepo{
  Future<Either<Failure,List<AddressModel>>>getAllAddress();
  Future<Either<Failure,List<AddressModel>>>getAllAddressByCurrentUser();
  Future<Either<Failure,AddressModel>>getAddressById({required int id});
  Future<Either<Failure,void>>insertAddress({required AddressModel addressModel});
  Future<Either<Failure,void>>updateAddress({required AddressModel addressUpdateInputModel});
  Future<Either<Failure,void>>deleteAddress({required int addressId});
  Future<Either<Failure,void>>insertAddressForCurrentUser({required AddressModel addressModel});
  Future<Either<Failure,AddressModel>>setAddressMain({required int id});
  Future<Either<Failure,AddressModel>>insertAddressAndReturnIdForCurrentUser({required AddressModel insertAddressModel});
  // setAddressMain
  /* Future<Either<Failure,int>>getAddressCount();
  Future<Either<Failure,List<AddressModel>>>getAllPaginatedAddress({required int pageSize,required int pageNumber,required String filter});*/
  Future<Either<Failure,AddressModel>>insertAddressAndReturnId({required AddressModel insertAddressModel});

}