abstract class InsertBranchServiceState{}
class InsertBranchServiceInitial extends InsertBranchServiceState{}
class InsertBranchServiceLoading extends InsertBranchServiceState{}
class InsertBranchServiceSuccess extends InsertBranchServiceState{}
class InsertBranchServiceFailure extends InsertBranchServiceState{
  final String errMessage;
  InsertBranchServiceFailure({required this.errMessage});
}
