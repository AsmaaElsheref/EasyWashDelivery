import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/branch_model.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'get_all_paginated_branch_state.dart';
class GetAllPaginatedBranchCubit extends Cubit<GetAllPaginatedBranchState> {
  final BranchRepo branchRepo;

  List<BranchModel> allBranches = []; // ✅ IMPORTANT

  GetAllPaginatedBranchCubit(this.branchRepo)
      : super(GetAllPaginatedBranchInitial());

  Future<void> getAllPaginatedBranch({
    required int pageSize,
    required int pageNumber,
    required String filter,
  }) async {
    if (pageNumber == 1) {
      emit(GetAllPaginatedBranchLoading());
      allBranches.clear(); // ✅ reset on new search
    }

    final result = await branchRepo.getAllPaginatedBranch(
      pageSize: pageSize,
      pageNumber: pageNumber,
      filter: filter,
    );

    result.fold(
          (failure) => emit(GetAllPaginatedBranchFailure(
        errMessage: failure.errorMessage,
      )),
          (list) {
        allBranches.addAll(list); // ✅ append

        emit(GetAllPaginatedBranchSuccess(
          getAllPaginatedBranchList: List.from(allBranches),
        ));
      },
    );
  }
}
/*class GetAllPaginatedBranchCubit extends Cubit<GetAllPaginatedBranchState>{
  final BranchRepo branchRepo;
  GetAllPaginatedBranchCubit(this.branchRepo):super(GetAllPaginatedBranchInitial());
  Future<void> getAllPaginatedBranch({
    required int pageSize,
    required int pageNumber,
    required String filter
  }) async {
    /*// Comment this out if you want to keep the old data displayed
     emit(GetFilteredCertificatesLoading());*/
    final result = await branchRepo.getAllPaginatedBranch(
      pageSize: pageSize,
      pageNumber: pageNumber, filter:filter,
    );

    result.fold(
          (failure) => emit(GetAllPaginatedBranchFailure(errMessage: failure.errorMessage)),
          (list) => emit(GetAllPaginatedBranchSuccess(getAllPaginatedBranchList: list)),
    );
  }
}*/
