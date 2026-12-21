abstract class DeleteBranchByIdState{}
class DeleteBranchByIdInitial extends DeleteBranchByIdState{}
class DeleteBranchByIdLoading extends DeleteBranchByIdState{}
class DeleteBranchByIdSuccess extends DeleteBranchByIdState{}
class DeleteBranchByIdFailure extends DeleteBranchByIdState{
  final String errMessage;
  DeleteBranchByIdFailure({required this.errMessage});
}