import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import 'my_addresses_state.dart';

class GetAllAddressByCurrentUserCubit extends Cubit<GetAllAddressByCurrentUserState>{
  final AddressRepo addressRepo;
  GetAllAddressByCurrentUserCubit(this.addressRepo):super(GetAllAddressByCurrentUserInitial());
  Future<void>getAllAddressByCurrentUser()async{
    emit(GetAllAddressByCurrentUserLoading());
    var result = await  addressRepo.getAllAddressByCurrentUser();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllAddressByCurrentUserFailure(errMessage: failure.errorMessage)), (getAllAddressByCurrentUser) => emit(GetAllAddressByCurrentUserSuccess(addressList: getAllAddressByCurrentUser)));
  }
}