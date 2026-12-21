import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import '../../../data/models/address_model.dart';
import 'insert_address_and_return_id_states.dart';
class InsertAddressAndReturnIdCubit extends Cubit<InsertAddressAndReturnIdState>{

  AddressRepo addressRepo;
  InsertAddressAndReturnIdCubit(this.addressRepo):super(InsertAddressAndReturnIdInitial());
  Future<AddressModel> insertAddressAndReturnId({required AddressModel addressModel}) async {

    emit(InsertAddressAndReturnIdLoading());
    final result = await addressRepo.insertAddressAndReturnId(
      insertAddressModel: addressModel,
    );

    return result.fold(
            (failure) {
          emit(InsertAddressAndReturnIdFailure( errMessage: failure.errorMessage));
          throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
        },
            (addressModel) {
          emit(InsertAddressAndReturnIdSuccess(addressModel: addressModel,),);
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

