import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repos/branch_repos/branch_repos.dart';
import 'get_laundry_by_branch_id_state.dart';
class GetLaundryByBranchIdCubit extends Cubit<GetLaundryByBranchIdState>{
  final BranchRepo branchRepo;
  GetLaundryByBranchIdCubit(this.branchRepo):super(GetLaundryByBranchIdInitial());
  Future<void>getLaundryByBranchId({required int ID})async{
    emit(GetLaundryByBranchIdLoading());
    var result = await branchRepo.getLaundryByBranchId(branchId: ID);
    result.fold((failure) => emit(GetLaundryByBranchIdFailure(errMessage: failure.errorMessage)), (getLaundryByBranchIdModel) => emit(GetLaundryByBranchIdSuccess(branchByIDModel: getLaundryByBranchIdModel)));
  }
}