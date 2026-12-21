import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/branch_service_model.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
import 'insert_branch_service_states.dart';

class InsertBranchServiceCubit extends Cubit<InsertBranchServiceState>{
  BranchServiceRepo branchServiceRepo;
  InsertBranchServiceCubit(this.branchServiceRepo):super(InsertBranchServiceInitial());
  Future<void> insertBranchService({required BranchServiceModel branchServiceModel}) async {
    emit(InsertBranchServiceLoading());
    var result = await branchServiceRepo.insertBranchService(branchServiceModel: branchServiceModel);
    result.fold(
          (failure) => emit(InsertBranchServiceFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertBranchServiceSuccess()),
    );
  }
}