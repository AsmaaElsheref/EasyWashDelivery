
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import '../../../data/models/address_model.dart';
import 'insert_address_states.dart';

class InsertAddressCubit extends Cubit<InsertAddressState>{
  AddressRepo addressRepo;
  InsertAddressCubit(this.addressRepo):super(InsertAddressInitial());
  Future<void> insertAddress({required AddressModel addressModel}) async {
    emit(InsertAddressLoading());
    var result = await addressRepo.insertAddress(addressModel: addressModel);
    result.fold(
          (failure) => emit(InsertAddressFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertAddressSuccess()),
    );
  }
}