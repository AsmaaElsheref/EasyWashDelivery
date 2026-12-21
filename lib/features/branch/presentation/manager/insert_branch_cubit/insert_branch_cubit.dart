import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/branch_model.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'insert_branch_states.dart';

class InsertBranchCubit extends Cubit<InsertBranchState>{
  BranchRepo branchRepo;
  InsertBranchCubit(this.branchRepo):super(InsertBranchInitial());
  Future<void> insertBranchService({required BranchModel branchModel}) async {
    emit(InsertBranchLoading());
    var result = await branchRepo.insertBranch(branchModel: branchModel);
    result.fold(
          (failure) => emit(InsertBranchFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertBranchSuccess()),
    );
  }
}