import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import 'set_address_main_state.dart';
class SetAddressMainCubit extends Cubit<SetAddressMainState>{
  final AddressRepo addressRepo;
  SetAddressMainCubit(this.addressRepo):super(SetAddressMainInitial());
  Future<void>getAddressById({required int ID})async{
    emit(SetAddressMainLoading());
    var result = await addressRepo.setAddressMain(id: ID);
    result.fold((failure) => emit(SetAddressMainFailure(errMessage: failure.errorMessage)), (addressMain) => emit(SetAddressMainSuccess(addressMain: addressMain)));
  }
}