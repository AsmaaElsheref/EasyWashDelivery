
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import '../../../data/models/address_model.dart';
import 'delete_address_by_id_state.dart';
class DeleteAddressByIdCubit extends Cubit<DeleteAddressByIdState>{
  final AddressRepo addressRepo;
  DeleteAddressByIdCubit(this.addressRepo):super(DeleteAddressByIdInitial());
  Future<void>deleteAddressById({required int id})async{
    emit(DeleteAddressByIdLoading());
    var result = await addressRepo.deleteAddress(addressId: id);
    result.fold((failure) => emit(DeleteAddressByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeleteAddressByIdSuccess()));
  }

}