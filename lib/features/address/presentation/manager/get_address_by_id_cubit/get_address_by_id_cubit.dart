import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/address_repo/address_repo.dart';
import 'get_address_by_id_state.dart';
class GetAddressByIdCubit extends Cubit<GetAddressByIdState>{
  final AddressRepo addressRepo;
  GetAddressByIdCubit(this.addressRepo):super(GetAddressByIdInitial());
  Future<void>getAddressById({required int ID})async{
    emit(GetAddressByIdLoading());
    var result = await addressRepo.getAddressById(id: ID);
    result.fold((failure) => emit(GetAddressByIdFailure(errMessage: failure.errorMessage)), (getAddressByIdModel) => emit(GetAddressByIdSuccess(addressByIDModel: getAddressByIdModel)));
  }
}