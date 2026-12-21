import '../../../data/models/branch_service_model.dart';

abstract class GetAllBranchServiceState {}
class GetAllBranchServiceInitial extends GetAllBranchServiceState {}
class GetAllBranchServiceLoading extends GetAllBranchServiceState {}
class GetAllBranchServiceSuccess extends GetAllBranchServiceState {
  List<BranchServiceModel>branchServiceList;
  GetAllBranchServiceSuccess({required this.branchServiceList});
}
class GetAllBranchServiceFailure extends GetAllBranchServiceState {
  final String errMessage;
  GetAllBranchServiceFailure({required this.errMessage});
}