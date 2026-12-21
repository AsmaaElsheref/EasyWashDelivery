
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../../../core/errors/failures.dart';
import '../../models/branch_service_model.dart';

abstract class BranchServiceRepo{
  Future<Either<Failure,List<BranchServiceModel>>>getAllBranchService();
  Future<Either<Failure,BranchServiceModel>>getBranchServiceById({required int ID});
  Future<Either<Failure,List<BranchServiceModel>>>getBranchServicesByServiceId({required int serviceId});
  Future<Either<Failure,void>>insertBranchService({required BranchServiceModel branchServiceModel});
  Future<Either<Failure,void>>updateBranchService({required BranchServiceModel branchServiceUpdateInputModel});
  Future<Either<Failure,void>>deleteBranchService({required int branchServiceId});
  Future<Either<Failure,int>>getBranchServiceCount();
  Future<Either<Failure,List<BranchServiceModel>>>getAllPaginatedBranchService({required int pageSize,required int pageNumber,required String filter});
}