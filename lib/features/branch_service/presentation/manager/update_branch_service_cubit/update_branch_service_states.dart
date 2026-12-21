abstract class UpdateBranchServiceState{}
class UpdateBranchServiceInitial extends UpdateBranchServiceState{}
class UpdateBranchServiceLoading extends UpdateBranchServiceState{}
class UpdateBranchServiceSuccess extends UpdateBranchServiceState{

}
class UpdateBranchServiceFailure extends UpdateBranchServiceState{
  final String errMessage;
  UpdateBranchServiceFailure({required this.errMessage});
}