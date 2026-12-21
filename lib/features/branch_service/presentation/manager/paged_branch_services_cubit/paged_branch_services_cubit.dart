import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
import 'paged_branch_services_state.dart';
class GetAllPaginatedBranchServiceCubit extends Cubit<GetAllPaginatedBranchServiceState>{
  final BranchServiceRepo branchServiceRepo;
  GetAllPaginatedBranchServiceCubit(this.branchServiceRepo):super(GetAllPaginatedBranchServiceInitial());
  Future<void> getAllPaginatedBranchService({
    required int pageSize,
    required int pageNumber,
    required String filter,
  }) async {
    /*// Comment this out if you want to keep the old data displayed
     emit(GetFilteredCertificatesLoading());*/
    final result = await branchServiceRepo.getAllPaginatedBranchService(
      filter: filter,
      pageSize: pageSize,
      pageNumber: pageNumber,
    );

    result.fold(
          (failure) => emit(GetAllPaginatedBranchServiceFailure(errMessage: failure.errorMessage)),
          (list) => emit(GetAllPaginatedBranchServiceSuccess(getAllPaginatedBranchServiceList: list)),
    );
  }
}
