


import '../../../data/models/branch_service_model.dart';

abstract class GetAllPaginatedBranchServiceState {}
class GetAllPaginatedBranchServiceInitial extends GetAllPaginatedBranchServiceState {}
class GetAllPaginatedBranchServiceLoading extends GetAllPaginatedBranchServiceState {}
class GetAllPaginatedBranchServiceSuccess extends GetAllPaginatedBranchServiceState {
  List<BranchServiceModel>getAllPaginatedBranchServiceList;
  GetAllPaginatedBranchServiceSuccess({required this.getAllPaginatedBranchServiceList});
}
class GetAllPaginatedBranchServiceFailure extends GetAllPaginatedBranchServiceState {
  final String errMessage;
  GetAllPaginatedBranchServiceFailure({required this.errMessage});
}