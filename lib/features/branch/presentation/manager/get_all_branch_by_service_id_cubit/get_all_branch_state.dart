import '../../../../branch_service/data/models/branch_service_model.dart';
import '../../../data/models/branch_model.dart';

abstract class GetAllBranchByServiceIdState {}
class GetAllBranchByServiceIdInitial extends GetAllBranchByServiceIdState {}
class GetAllBranchByServiceIdLoading extends GetAllBranchByServiceIdState {}
class GetAllBranchByServiceIdSuccess extends GetAllBranchByServiceIdState {
  List<BranchModel>branchListByServiceId;
  GetAllBranchByServiceIdSuccess({required this.branchListByServiceId});
}
class GetAllBranchByServiceIdFailure extends GetAllBranchByServiceIdState {
  final String errMessage;
  GetAllBranchByServiceIdFailure({required this.errMessage});
}