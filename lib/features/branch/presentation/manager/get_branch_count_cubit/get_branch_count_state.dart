abstract class GetBranchCountState {}

class GetBranchCountInitial extends GetBranchCountState {}

class GetBranchCountLoading extends GetBranchCountState {}

class GetBranchCountSuccess extends GetBranchCountState {
  int branchCount;
  GetBranchCountSuccess({required this.branchCount});
}

class GetBranchCountFailure extends GetBranchCountState {
  final String errMessage;
  GetBranchCountFailure({required this.errMessage});
}
