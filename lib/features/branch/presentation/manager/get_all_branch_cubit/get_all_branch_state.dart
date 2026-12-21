import '../../../../branch_service/data/models/branch_service_model.dart';
import '../../../data/models/branch_model.dart';

abstract class GetAllBranchState {}
class GetAllBranchInitial extends GetAllBranchState {}
class GetAllBranchLoading extends GetAllBranchState {}
class GetAllBranchSuccess extends GetAllBranchState {
  List<BranchModel>branchList;
  GetAllBranchSuccess({required this.branchList});
}
class GetAllBranchFailure extends GetAllBranchState {
  final String errMessage;
  GetAllBranchFailure({required this.errMessage});
}