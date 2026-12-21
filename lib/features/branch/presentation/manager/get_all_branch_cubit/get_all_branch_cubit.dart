import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'get_all_branch_state.dart';
class GetAllBranchCubit extends Cubit<GetAllBranchState>{
  final BranchRepo branchRepo;
  GetAllBranchCubit(this.branchRepo):super(GetAllBranchInitial());
  Future<void>getAllBranch()async{
    emit(GetAllBranchLoading());
    var result = await  branchRepo.getAllBranch();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllBranchFailure(errMessage: failure.errorMessage)), (getAllBranch) => emit(GetAllBranchSuccess(branchList: getAllBranch)));
  }
}