import 'package:app/features/branch_service/presentation/manager/update_branch_service_cubit/update_branch_service_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/branch_service_model.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
class UpdateBranchServiceCubit extends Cubit<UpdateBranchServiceState>{
  BranchServiceRepo branchServiceRepo;
  UpdateBranchServiceCubit(this.branchServiceRepo):super(UpdateBranchServiceInitial());

  Future<void> updateBranchService({required BranchServiceModel branchServiceUpdateInputModel}) async {
    emit(UpdateBranchServiceLoading());
    var result = await branchServiceRepo.updateBranchService( branchServiceUpdateInputModel:branchServiceUpdateInputModel);
    result.fold(
          (failure) => emit(UpdateBranchServiceFailure(errMessage: failure.errorMessage)),
          (_) => emit(UpdateBranchServiceSuccess()),
    );
  }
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
}