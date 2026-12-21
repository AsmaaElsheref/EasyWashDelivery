abstract class InsertBranchState{}
class InsertBranchInitial extends InsertBranchState{}
class InsertBranchLoading extends InsertBranchState{}
class InsertBranchSuccess extends InsertBranchState{}
class InsertBranchFailure extends InsertBranchState{
  final String errMessage;
  InsertBranchFailure({required this.errMessage});
}
