import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
import 'get_all_branch_service_state.dart';
class GetAllBranchServiceCubit extends Cubit<GetAllBranchServiceState>{
  final BranchServiceRepo branchServiceRepo;
  GetAllBranchServiceCubit(this.branchServiceRepo):super(GetAllBranchServiceInitial());
  Future<void>getAllBranchService()async{
    emit(GetAllBranchServiceLoading());
    var result = await  branchServiceRepo.getAllBranchService();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllBranchServiceFailure(errMessage: failure.errorMessage)), (getAllBranchService) => emit(GetAllBranchServiceSuccess(branchServiceList: getAllBranchService)));
  }
}