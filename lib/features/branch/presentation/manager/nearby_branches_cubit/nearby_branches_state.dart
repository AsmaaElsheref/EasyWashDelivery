


import '../../../data/models/branch_model.dart';

abstract class GetAllPaginatedBranchByLocationState {}
class GetAllPaginatedBranchByLocationInitial extends GetAllPaginatedBranchByLocationState {}
class GetAllPaginatedBranchByLocationLoading extends GetAllPaginatedBranchByLocationState {}
class GetAllPaginatedBranchByLocationSuccess extends GetAllPaginatedBranchByLocationState {
  List<BranchModel>getAllPaginatedBranchListByLocation;
  GetAllPaginatedBranchByLocationSuccess({required this.getAllPaginatedBranchListByLocation});
}
class GetAllPaginatedBranchByLocationFailure extends GetAllPaginatedBranchByLocationState {
  final String errMessage;
  GetAllPaginatedBranchByLocationFailure({required this.errMessage});
}