import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'nearby_branches_state.dart';
class GetAllPaginatedBranchByLocationCubit extends Cubit<GetAllPaginatedBranchByLocationState>{
  final BranchRepo branchRepo;
  GetAllPaginatedBranchByLocationCubit(this.branchRepo):super(GetAllPaginatedBranchByLocationInitial());
  Future<void> getAllPaginatedBranchByLocation({
    required int pageSize,
    required int pageNumber,
    required double longitude,
    required double latitude,
  }) async {
    /*// Comment this out if you want to keep the old data displayed
     emit(GetFilteredCertificatesLoading());*/
    final result = await branchRepo.getAllPaginatedBranchByLocation(
      pageSize: pageSize,
      pageNumber: pageNumber, longitude: longitude, latitude: latitude);

    result.fold(
          (failure) => emit(GetAllPaginatedBranchByLocationFailure(errMessage: failure.errorMessage)),
          (list) => emit(GetAllPaginatedBranchByLocationSuccess(getAllPaginatedBranchListByLocation: list)),
    );
  }
}
