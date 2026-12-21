import 'package:app/features/address/presentation/manager/update_address_cubit/update_address_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/address_repo/address_repo.dart';
import '../../../data/models/address_model.dart';
/*void acceptUser(AcceptedRequests acceptedRequest) {
    final updatedPending = List<AcceptedRequests>.from(state.campingGroupByIDModel.pendingRequests!)
      ..removeWhere((element) => element.id == acceptedRequest.id);

    final updatedAccepted = List<AcceptedRequests>.from(state.campingGroupByIDModel.acceptedRequests ?? [])
      ..add(acceptedRequest);

    final updatedModel = state.campingGroupByIDModel.copyWith(
      pendingRequests: updatedPending,
      acceptedRequests: updatedAccepted,
    );

    emit(CampingGroupByIDSuccess(updatedModel));
  }*/
class UpdateAddressCubit extends Cubit<UpdateAddressState>{
  AddressRepo addressRepo;
  UpdateAddressCubit(this.addressRepo):super(UpdateAddressInitial());

  Future<void> updateAddress({required AddressModel addressUpdateInputModel}) async {
    emit(UpdateAddressLoading());
    var result = await addressRepo.updateAddress(addressUpdateInputModel:addressUpdateInputModel);
    result.fold(
          (failure) => emit(UpdateAddressFailure(errMessage: failure.errorMessage)),
          (_) => emit(UpdateAddressSuccess()),
    );
  }

}