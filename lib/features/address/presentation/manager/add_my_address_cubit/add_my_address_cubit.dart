
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import '../../../data/models/address_model.dart';
import 'add_my_address_state.dart';

class InsertAddressForCurrentUserCubit extends Cubit<InsertAddressForCurrentUserState>{
  AddressRepo addressRepo;
  InsertAddressForCurrentUserCubit(this.addressRepo):super(InsertAddressForCurrentUserInitial());
  Future<void> insertAddressForCurrentUser({required AddressModel addressModel}) async {
    emit(InsertAddressForCurrentUserLoading());
    var result = await addressRepo.insertAddressForCurrentUser(addressModel: addressModel);
    result.fold(
          (failure) => emit(InsertAddressForCurrentUserFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertAddressForCurrentUserSuccess()),
    );
  }
}