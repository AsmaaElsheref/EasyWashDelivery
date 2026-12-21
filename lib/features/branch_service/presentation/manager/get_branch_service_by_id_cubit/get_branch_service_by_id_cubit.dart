import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
import 'get_branch_service_by_id_state.dart';
class GetBranchServiceByIdCubit extends Cubit<GetBranchServiceByIdState>{
  final BranchServiceRepo branchServiceRepo;
  GetBranchServiceByIdCubit(this.branchServiceRepo):super(GetBranchServiceByIdInitial());
  Future<void>getBranchServiceById({required int ID})async{
    emit(GetBranchServiceByIdLoading());
    var result = await branchServiceRepo.getBranchServiceById(ID: ID);
    result.fold((failure) => emit(GetBranchServiceByIdFailure(errMessage: failure.errorMessage)), (getBranchServiceModel) => emit(GetBranchServiceByIdSuccess(branchServiceByIDModel: getBranchServiceModel)));
  }
}