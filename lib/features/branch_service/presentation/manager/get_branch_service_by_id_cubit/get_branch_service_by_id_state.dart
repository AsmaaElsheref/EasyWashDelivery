


import '../../../data/models/branch_service_model.dart';

abstract class GetBranchServiceByIdState{}
class GetBranchServiceByIdInitial extends GetBranchServiceByIdState{}
class GetBranchServiceByIdLoading extends GetBranchServiceByIdState{}
class GetBranchServiceByIdSuccess extends  GetBranchServiceByIdState{
  final BranchServiceModel branchServiceByIDModel ;
  GetBranchServiceByIdSuccess({required this.branchServiceByIDModel});
}
class GetBranchServiceByIdFailure extends GetBranchServiceByIdState{
  final String errMessage;
  GetBranchServiceByIdFailure({required this.errMessage});
}