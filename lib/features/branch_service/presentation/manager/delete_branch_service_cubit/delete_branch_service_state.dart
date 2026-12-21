abstract class DeleteBranchServiceByIdState{}
class DeleteBranchServiceByIdInitial extends DeleteBranchServiceByIdState{}
class DeleteBranchServiceByIdLoading extends DeleteBranchServiceByIdState{}
class DeleteBranchServiceByIdSuccess extends DeleteBranchServiceByIdState{}
class DeleteBranchServiceByIdFailure extends DeleteBranchServiceByIdState{
  final String errMessage;
  DeleteBranchServiceByIdFailure({required this.errMessage});
}