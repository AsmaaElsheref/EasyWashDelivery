


import '../../../data/models/branch_model.dart';

abstract class GetBranchByIdState{}
class GetBranchByIdInitial extends GetBranchByIdState{}
class GetBranchByIdLoading extends GetBranchByIdState{}
class GetBranchByIdSuccess extends  GetBranchByIdState{
  final BranchModel branchByIDModel ;
  GetBranchByIdSuccess({required this.branchByIDModel});
}
class GetBranchByIdFailure extends GetBranchByIdState{
  final String errMessage;
  GetBranchByIdFailure({required this.errMessage});
}