import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repos/branch_repos/branch_repos.dart';
import 'get_branch_by_id_state.dart';
class GetBranchByIdCubit extends Cubit<GetBranchByIdState>{
  final BranchRepo branchRepo;
  GetBranchByIdCubit(this.branchRepo):super(GetBranchByIdInitial());
  Future<void>getBranchById({required int ID})async{
    emit(GetBranchByIdLoading());
    var result = await branchRepo.getBranchById(ID: ID);
    result.fold((failure) => emit(GetBranchByIdFailure(errMessage: failure.errorMessage)), (getBranchByIdModel) => emit(GetBranchByIdSuccess(branchByIDModel: getBranchByIdModel)));
  }
}