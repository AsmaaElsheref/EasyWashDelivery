


import '../../../data/models/branch_model.dart';

abstract class GetAllPaginatedBranchState {}
class GetAllPaginatedBranchInitial extends GetAllPaginatedBranchState {}
class GetAllPaginatedBranchLoading extends GetAllPaginatedBranchState {}
class GetAllPaginatedBranchSuccess extends GetAllPaginatedBranchState {
  List<BranchModel>getAllPaginatedBranchList;
  GetAllPaginatedBranchSuccess({required this.getAllPaginatedBranchList});
}
class GetAllPaginatedBranchFailure extends GetAllPaginatedBranchState {
  final String errMessage;
  GetAllPaginatedBranchFailure({required this.errMessage});
}