abstract class UpdateBranchState{}
class UpdateBranchInitial extends UpdateBranchState{}
class UpdateBranchLoading extends UpdateBranchState{}
class UpdateBranchSuccess extends UpdateBranchState{

}
class UpdateBranchFailure extends UpdateBranchState{
  final String errMessage;
  UpdateBranchFailure({required this.errMessage});
}