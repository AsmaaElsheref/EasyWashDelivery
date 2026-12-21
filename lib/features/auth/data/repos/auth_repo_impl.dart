import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/constants/endpoint.dart';
import '../../../../core/data_provider/remote/dio_helper.dart';
import '../../../../core/errors/failures.dart';
import '../models/generate_code_model.dart';
import '../models/login_input_model.dart';
import '../models/login_model.dart';
import '../models/verify_code_input_model.dart';
import '../models/verify_delivery_code_model.dart';
import 'auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  /*@override
  Future<Either<Failure, String>> signUp({
    required UserModel signUpInputModel,
  }) async {
    try {
      final response = await DioHelper.postData(
        url: EndPoints.registerEndPoint,
        data: signUpInputModel.toJson(),
      );

      if (response.statusCode == 200) {
        print("Raw response: ${response.data}");

        // 🔥 هنا بقى الفرق
        final token = response.data.toString();

        if (token.isNotEmpty) {
          return Right(token);
        } else {
          return Left(ServerFailure("Token is empty"));
        }
      } else {
        return Left(
          ServerFailure(response.data['message'] ?? "Login failed"),
        );
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/
  /*Future<Either<Failure, String>> signUp(
      {required UserModel signUpInputModel}) async {
    try {
      final response = await DioHelper.postData(
        url: EndPoints.loginEndPoint,
        data: signUpInputModel.toJson(),
      );
      if (response.statusCode == 200) {
        final signupModel = SignUpModel.fromJson(response.data);
        if (signupModel.token != null && signupModel.token!.isNotEmpty) {
          return Right(signupModel.token!);
        } else {
          return Left(ServerFailure("Invalid token from server"));
        }
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Login failed"));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/
  /* @override
  Future<Either<Failure, SignUpModel>> signUp({required UserModel signUpInputModel}) async{
    // TODO: implement signUp
    SignUpModel signUpModel ;
    var response = await DioHelper.postData(
      url: EndPoints.registerEndPoint,
      data: signUpInputModel.toJson(),
          token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(signUpInputModel);
        return  Right(signUpModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/

  @override
  Future<Either<Failure, LoginModel>> login({
    required LoginInputModel loginInputModel,
  }) async {
    try {
      final response = await DioHelper.postData(
        url: EndPoints.loginEndPoint,
        data: loginInputModel.toJson(),
      );

      if (response.statusCode == 200) {
        final loginModel = LoginModel.fromJson(response.data);

        if (loginModel.token != null && loginModel.token!.isNotEmpty) {
          return Right(loginModel);
        } else {
          return Left(ServerFailure("Invalid token from server"));
        }
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Login failed"));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, GenerateCodeModel>> generateCode({
    required String phoneNumber,
  }) async {
    try {
      final response = await DioHelper.postStringsData(
        data: '"$phoneNumber"', // 👈 IMPORTANT
        url: EndPoints.generateCodeEndPoint,
      );

      final model = GenerateCodeModel.fromJson(response.data);
      return Right(model);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  /* /* @override
  Future<Either<Failure, GenerateCodeModel>> generateCode({required String phoneNumber}) async{
    // TODO: implement generateCode
    try {
      final response = await DioHelper.postData(
        url: EndPoints.generateCodeEndPoint,
        data: {
          phoneNumber: phoneNumber,
          // "code": code,
        },
        //  data: loginInputModel.toJson(),
      );

      if (response.statusCode == 200) {
        final generateCodeModel = GenerateCodeModel.fromJson(response.data);

        if (generateCodeModel.code != null && generateCodeModel.code!.isNotEmpty) {
          return Right(generateCodeModel);
        } else {
          return Left(ServerFailure("Invalid token from server"));
        }
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Login failed"));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/
  @override
  Future<Either<Failure, GenerateCodeModel>> generateCode({
    required String phoneNumber,
  }) async {
    try {
      /// 🔍 PRINT WHAT YOU SEND
      print('📤 REQUEST BODY (RAW STRING): "$phoneNumber"');

      final response = await DioHelper.postStringsData(
        url: EndPoints.generateCodeEndPoint,
        // ✅ send raw string body
        data: {
          "string": "$phoneNumber"
        }
      );

      /// 🔍 PRINT RESPONSE
      print('📥 STATUS CODE: ${response.statusCode}');
      print('📥 RESPONSE DATA: ${response.data}');
      print('📥 RESPONSE TYPE: ${response.data.runtimeType}');

      if (response.statusCode == 200) {
        final generateCodeModel = GenerateCodeModel.fromJson(response.data);

        if (generateCodeModel.code != null &&
            generateCodeModel.code!.isNotEmpty) {
          return Right(generateCodeModel);
        } else {
          return Left(ServerFailure("Invalid code from server"));
        }
      } else {
        return Left(
          ServerFailure(
            response.data.toString(),
          ),
        );
      }
    } catch (e) {
      print('❌ ERROR: $e');

      if (e is DioError) {
        print('❌ DIO RESPONSE: ${e.response?.data}');
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/
  /*
  @override
  Future<Either<Failure, GenerateCodeModel>> generateCode({
    required String phoneNumber,
  }) async {
    try {
      final requestData = {
        "$phoneNumber": phoneNumber,
      };

      /// 🔍 PRINT REQUEST
      print('📤 GenerateCode REQUEST DATA: $phoneNumber');

      final response = await DioHelper.postData(
        url: EndPoints.generateCodeEndPoint,
        data: requestData,
      );

      /// 🔍 PRINT RESPONSE INFO
      print('📥 STATUS CODE: ${response.statusCode}');
      print('📥 RESPONSE DATA: ${response.data}');
      print('📥 RESPONSE TYPE: ${response.data.runtimeType}');

      if (response.statusCode == 200) {
        final generateCodeModel = GenerateCodeModel.fromJson(response.data);

        print('✅ PARSED CODE: ${generateCodeModel.code}');

        if (generateCodeModel.code != null &&
            generateCodeModel.code!.isNotEmpty) {
          return Right(generateCodeModel);
        } else {
          return Left(ServerFailure("Invalid code from server"));
        }
      } else {
        return Left(
          ServerFailure(
            response.data is Map
                ? response.data['message']?.toString() ?? "Login failed"
                : response.data.toString(),
          ),
        );
      }
    } catch (e) {
      /// 🔴 PRINT ERROR
      print('❌ GENERATE CODE ERROR: $e');

      if (e is DioError) {
        print('❌ DIO ERROR DATA: ${e.response?.data}');
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/

  @override
  Future<Either<Failure, VerifyDeliveryCodeModel>> verify({
    required VerifyDeliveryCodeInputModel verifyCodeInputModel,
  }) async {
    // TODO: implement verify
    try {
      final response = await DioHelper.postData(
        url: EndPoints.verifyDeliveryCodeEndPoint,
        data: verifyCodeInputModel.toJson(),
      );
      if (response.statusCode == 200) {
        final verifyModel = VerifyDeliveryCodeModel.fromJson(response.data);

        if (verifyModel.token != null && verifyModel.token!.isNotEmpty) {
          return Right(verifyModel);
        } else {
          return Left(ServerFailure("Invalid token from server"));
        }
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Login failed"));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, String>> uploadImage({required File image}) async {
    try {
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(image.path),
      });

      final response = await DioHelper.postFormData(
        url: EndPoints.uploadLoginImage,
        data: formData,
      );
      if (response.statusCode == 200) {
        final fileName = response.data.toString().trim();

        final url = EndPoints.resolveLoginImageUrl(fileName);

        return Right(url);
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Upload failed"));
      }
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
  /*@override
  Future<Either<Failure, void>> openMessageFile({required String fileUrl}) async {
    try {
      final uri = Uri.parse(fileUrl);

      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        return const Right(null);
      } else {
        return Left(ServerFailure("❌ لا يمكن فتح الملف"));
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }*/

  /* @override
  Future<Either<Failure, VerifyCodeModel>> verifyCode({
    required String phoneNumber,
    required String code,
  }) async {
    try {
      final response = await DioHelper.postData(
        url: EndPoints.verifyCodeEndPoint,
        data: {
          "phone": phoneNumber,
          "code": code,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final verifyCodeModel = VerifyCodeModel.fromJson(response.data);

        if (verifyCodeModel.code != null &&
            verifyCodeModel.code!.isNotEmpty) {
          return Right(verifyCodeModel);
        } else {
          return Left(ServerFailure("Invalid verification code"));
        }
      } else {
        return Left(
          ServerFailure(
            response.data is Map
                ? response.data['message'] ?? "Verification failed"
                : "Verification failed",
          ),
        );
      }
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }*/
  /*@override
  Future<Either<Failure, GenerateCodeModel>> verifyCode({required String phoneNumber}) async{
    // TODO: implement verifyCode
    try {
      final response = await DioHelper.postData(
        url: EndPoints.generateCodeEndPoint,
        data: {
          "phone": phoneNumber,
          // "code": code,
        },
       //  data: loginInputModel.toJson(),
      );

      if (response.statusCode == 200) {
        final verifyCodeModel = GenerateCodeModel.fromJson(response.data);

        if (verifyCodeModel.code != null && verifyCodeModel.code!.isNotEmpty) {
          return Right(verifyCodeModel);
        } else {
          return Left(ServerFailure("Invalid token from server"));
        }
      } else {
        return Left(ServerFailure(response.data['message'] ?? "Login failed"));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/
}
/*@override
  Future<Either<Failure, void>> deleteBranch({required int branchId}) {
    // TODO: implement deleteBranch
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<BranchModel>>> getAllBranch() async{
    // TODO: implement getAllBranch
    List<BranchModel>getBranchList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllBranch
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getBranchList.add(BranchModel.fromJson(branch));
        }
        return Right(getBranchList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, BranchModel>> getBranchById({required int ID}) async{
    // TODO: implement getBranchById
    BranchModel branchModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getBranchById}$ID');
    try {
      if (response.statusCode == 200) {
        branchModel = BranchModel.fromJson(response.data);
        return Right(branchModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, int>> getBranchCount() async{
    // TODO: implement getBranchCount
    var response = await DioHelper.getData(
        url: EndPoints.getBranchCount
      //  ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        return Right(response.data);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<BranchModel>>> getAllPaginatedBranch({required int pageSize, required int pageNumber,required String filter}) async{
    // TODO: implement getFilteredBranch
    List<BranchModel>getAllPaginatedCategoryList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getAllPaginatedBranch}filter=$filter&page=$pageNumber&pageSize=$pageSize'
      //  , token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getAllPaginatedCategoryList.add(BranchModel.fromJson(branch));
        }
        return Right(getAllPaginatedCategoryList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertBranch({required BranchModel branchModel}) async{
    // TODO: implement insertBranch
    var response = await DioHelper.postData(
      url: EndPoints.insertBranch,
      data: branchModel.toJson(),
      //    token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(branchModel);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> updateBranch({required BranchModel branchUpdateInputModel}) async{
    // TODO: implement updateBranch
    var response = await DioHelper.putData(
      url: EndPoints.updateBranch,
      data: branchUpdateInputModel.toJson(),
      //  token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(response.data['message']);
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }*/
