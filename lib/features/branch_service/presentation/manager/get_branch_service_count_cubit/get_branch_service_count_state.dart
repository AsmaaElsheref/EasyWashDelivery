abstract class GetBranchServiceCountState {}

class GetBranchServiceCountInitial extends GetBranchServiceCountState {}

class GetBranchServiceCountLoading extends GetBranchServiceCountState {}

class GetBranchServiceCountSuccess extends GetBranchServiceCountState {
  int branchServiceCount;
  GetBranchServiceCountSuccess({required this.branchServiceCount});
}

class GetBranchServiceCountFailure extends GetBranchServiceCountState {
  final String errMessage;
  GetBranchServiceCountFailure({required this.errMessage});
}
