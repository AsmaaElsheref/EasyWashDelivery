
import 'package:app/features/branch/presentation/manager/update_branch_cubit/update_branch_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../branch_service/data/repos/branch_service_repos/branch_service_repos.dart';
import '../../../data/models/branch_model.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';

class UpdateBranchCubit extends Cubit<UpdateBranchState>{
  BranchRepo branchRepo;
  UpdateBranchCubit(this.branchRepo):super(UpdateBranchInitial());

  Future<void> updateBranch({required BranchModel branchUpdateInputModel}) async {
    emit(UpdateBranchLoading());
    var result = await branchRepo.updateBranch( branchUpdateInputModel:branchUpdateInputModel);
    result.fold(
          (failure) => emit(UpdateBranchFailure(errMessage: failure.errorMessage)),
          (_) => emit(UpdateBranchSuccess()),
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