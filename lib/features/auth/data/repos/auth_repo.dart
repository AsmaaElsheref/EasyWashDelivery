import 'dart:io';

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';

import '../models/generate_code_model.dart';
import '../models/login_input_model.dart';
import '../models/login_model.dart';
import '../models/verify_code_input_model.dart';
import '../models/verify_delivery_code_model.dart';

abstract class AuthRepo{
  // Future<Either<Failure,String>>signUp({required UserModel signUpInputModel});
  Future<Either<Failure,GenerateCodeModel>>generateCode({required String phoneNumber});
  Future<Either<Failure,VerifyDeliveryCodeModel>>verify({required VerifyDeliveryCodeInputModel verifyCodeInputModel});
  Future<Either<Failure,LoginModel>>login({required LoginInputModel loginInputModel});
  Future<Either<Failure, String>> uploadImage({required File image});
  /*Future<Either<Failure, MessageFiles>> pickMessageFile();
  Future<Either<Failure, String>> uploadMessageFile({required MessageFiles file});
  Future<Either<Failure, void>> openMessageFile({required String fileUrl});*/
  // Future<Either<Failure,SignUpModel>>getCurrentUserData();
}
/* Future<Either<Failure,List<BranchModel>>>getAllBranch();
  Future<Either<Failure,BranchModel>>getBranchById({required int ID});
  Future<Either<Failure,void>>updateBranch({required BranchModel branchUpdateInputModel});
  Future<Either<Failure,void>>deleteBranch({required int branchId});
  Future<Either<Failure,int>>getBranchCount();
  Future<Either<Failure,List<BranchModel>>>getAllPaginatedBranch({required int pageSize,required int pageNumber,required String filter});*/