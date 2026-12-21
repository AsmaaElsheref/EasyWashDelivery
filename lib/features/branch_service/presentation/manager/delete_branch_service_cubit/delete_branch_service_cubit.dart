import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
import 'delete_branch_service_state.dart';
class DeleteBranchServiceByIdCubit extends Cubit<DeleteBranchServiceByIdState>{
  final BranchServiceRepo branchServiceRepo;
  DeleteBranchServiceByIdCubit(this.branchServiceRepo):super(DeleteBranchServiceByIdInitial());
  Future<void>deleteCertificateById({required int id})async{
    emit(DeleteBranchServiceByIdLoading());
    var result = await branchServiceRepo.deleteBranchService(branchServiceId: id);
    result.fold((failure) => emit(DeleteBranchServiceByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeleteBranchServiceByIdSuccess()));
  }

}