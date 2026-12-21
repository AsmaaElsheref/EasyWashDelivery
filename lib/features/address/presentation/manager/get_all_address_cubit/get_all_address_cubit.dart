import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import 'get_all_address_state.dart';
class GetAllAddressCubit extends Cubit<GetAllAddressState>{
  final AddressRepo addressRepo;
  GetAllAddressCubit(this.addressRepo):super(GetAllAddressInitial());
  Future<void>getAllAddress()async{
    emit(GetAllAddressLoading());
    var result = await  addressRepo.getAllAddress();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllAddressFailure(errMessage: failure.errorMessage)), (getAllAddress) => emit(GetAllAddressSuccess(addressList: getAllAddress)));
  }
}