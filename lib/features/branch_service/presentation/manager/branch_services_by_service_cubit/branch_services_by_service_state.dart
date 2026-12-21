import '../../../data/models/branch_service_model.dart';

abstract class GetAllBranchServiceByServiceIdState {}
class GetAllBranchServiceByServiceIdInitial extends GetAllBranchServiceByServiceIdState {}
class GetAllBranchServiceByServiceIdLoading extends GetAllBranchServiceByServiceIdState {}
class GetAllBranchServiceByServiceIdSuccess extends GetAllBranchServiceByServiceIdState {
  List<BranchServiceModel>branchServiceByServiceIdList;
  GetAllBranchServiceByServiceIdSuccess({required this.branchServiceByServiceIdList});
}
class GetAllBranchServiceByServiceIdFailure extends GetAllBranchServiceByServiceIdState {
  final String errMessage;
  GetAllBranchServiceByServiceIdFailure({required this.errMessage});
}