import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'get_all_branch_state.dart';
class GetAllBranchByServiceIdCubit extends Cubit<GetAllBranchByServiceIdState>{
  final BranchRepo branchRepo;
  GetAllBranchByServiceIdCubit(this.branchRepo):super(GetAllBranchByServiceIdInitial());
  Future<void>getAllBranchByServiceId({required int serviceId})async{
    emit(GetAllBranchByServiceIdLoading());
    var result = await  branchRepo.getAllBranchByServiceId(serviceId: serviceId);
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllBranchByServiceIdFailure(errMessage: failure.errorMessage)), (getAllBranch) => emit(GetAllBranchByServiceIdSuccess(branchListByServiceId: getAllBranch)));
  }
}