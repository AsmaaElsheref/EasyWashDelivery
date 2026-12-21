import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'delete_branch_by_id_state.dart';
class DeleteBranchByIdCubit extends Cubit<DeleteBranchByIdState>{
  final BranchRepo branchRepo;
  DeleteBranchByIdCubit(this.branchRepo):super(DeleteBranchByIdInitial());
  Future<void>deleteBranchById({required int id})async{
    emit(DeleteBranchByIdLoading());
    var result = await branchRepo.deleteBranch(branchId: id);
    result.fold((failure) => emit(DeleteBranchByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeleteBranchByIdSuccess()));
  }

}