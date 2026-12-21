


import '../../../data/models/branch_model.dart';

abstract class GetLaundryByBranchIdState{}
class GetLaundryByBranchIdInitial extends GetLaundryByBranchIdState{}
class GetLaundryByBranchIdLoading extends GetLaundryByBranchIdState{}
class GetLaundryByBranchIdSuccess extends  GetLaundryByBranchIdState{
  final BranchModel branchByIDModel ;
  GetLaundryByBranchIdSuccess({required this.branchByIDModel});
}
class GetLaundryByBranchIdFailure extends GetLaundryByBranchIdState{
  final String errMessage;
  GetLaundryByBranchIdFailure({required this.errMessage});
}