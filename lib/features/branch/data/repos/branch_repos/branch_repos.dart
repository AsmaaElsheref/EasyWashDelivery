
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../../../core/errors/failures.dart';
import '../../models/branch_model.dart';

abstract class BranchRepo{
  Future<Either<Failure,BranchModel>>getLaundryByBranchId({required int branchId});
  Future<Either<Failure,List<BranchModel>>>getAllBranch();
  Future<Either<Failure,List<BranchModel>>>getAllBranchByServiceId({required int serviceId});
  Future<Either<Failure,List<BranchModel>>>getAllPaginatedBranchByLocation({required double longitude,required double latitude,required int pageSize,required int pageNumber});
  Future<Either<Failure,BranchModel>>getBranchById({required int ID});
  Future<Either<Failure,void>>insertBranch({required BranchModel branchModel});
  Future<Either<Failure,void>>updateBranch({required BranchModel branchUpdateInputModel});
  Future<Either<Failure,void>>deleteBranch({required int branchId});
  Future<Either<Failure,int>>getBranchCount({required String filter});
  Future<Either<Failure,int>>getBranchCountByLocation({required double longitude,required double latitude });
  Future<Either<Failure,List<BranchModel>>>getAllPaginatedBranch({required int pageSize,required int pageNumber,required String filter});
}