
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:app/features/delivery_process/presentation/manager/update_delivery_process_cubit/update_delivery_process_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
class UpdateDeliveryProcessCubit extends Cubit<UpdateDeliveryProcessState>{
  DeliveryProcessRepo deliveryProcessRepo;
  UpdateDeliveryProcessCubit(this.deliveryProcessRepo):super(UpdateDeliveryProcessInitial());

  Future<void> updateDeliveryProcess({required DeliveryProcessModel deliveryProcessUpdateInputModel}) async {
    emit(UpdateDeliveryProcessLoading());
    var result = await deliveryProcessRepo.updateDeliveryProcess(deliveryProcessUpdateInputModel:deliveryProcessUpdateInputModel);
    result.fold(
          (failure) => emit(UpdateDeliveryProcessFailure(errMessage: failure.errorMessage)),
          (_) => emit(UpdateDeliveryProcessSuccess()),
    );
  }
}