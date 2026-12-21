
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import '../../../data/models/address_model.dart';
import 'add_my_address_with_id_state.dart';
class InsertAddressAndReturnIdForCurrentUserCubit extends Cubit<InsertAddressAndReturnIdForCurrentUserState>{

  AddressRepo addressRepo;
  InsertAddressAndReturnIdForCurrentUserCubit(this.addressRepo):super(InsertAddressAndReturnIdForCurrentUserInitial());
  Future<AddressModel> insertAddressAndReturnIdForCurrentUser({required AddressModel addressModel}) async {

    emit(InsertAddressAndReturnIdForCurrentUserLoading());
    final result = await addressRepo.insertAddressAndReturnIdForCurrentUser(
      insertAddressModel: addressModel,
    );

    return result.fold(
            (failure) {
          emit(InsertAddressAndReturnIdForCurrentUserFailure( errMessage: failure.errorMessage));
          throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
        },
            (addressModel) {
          emit(InsertAddressAndReturnIdForCurrentUserSuccess(addressModel: addressModel,),);
          return addressModel;
        }


    );
  }
}

/*class InsertAddressAndReturnIdCubit extends Cubit<InsertAddressAndReturnIdState>{

  AddressRepo addressRepo;
  InsertAddressAndReturnIdCubit(this.addressRepo):super(InsertAddressAndReturnIdInitial());
  Future<int> insertAddressAndReturnId({required AddressModel insertAddressModel}) async {

    emit(InsertAddressAndReturnIdLoading());
    final result = await addressRepo.insertAddressAndReturnId(
      insertAddressModel: insertAddressModel,
    );
    return result.fold(
          (failure) {
            emit(InsertAddressAndReturnIdFailure( errMessage: failure.errorMessage));
        throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
      },
          (addressId) {
        emit(InsertAddressAndReturnIdSuccess(addressModel:addressId));
        return addressId;
      },
    );
  }
  }*/

