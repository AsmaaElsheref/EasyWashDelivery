abstract class GetBranchCountByLocationState {}

class GetBranchCountByLocationInitial extends GetBranchCountByLocationState {}

class GetBranchCountByLocationLoading extends GetBranchCountByLocationState {}

class GetBranchCountByLocationSuccess extends GetBranchCountByLocationState {
  int branchCountByLocation;
  GetBranchCountByLocationSuccess({required this.branchCountByLocation});
}

class GetBranchCountByLocationFailure extends GetBranchCountByLocationState {
  final String errMessage;
  GetBranchCountByLocationFailure({required this.errMessage});
}
