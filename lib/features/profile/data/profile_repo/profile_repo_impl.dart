import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/constants/endpoint.dart';
import '../../../../core/data_provider/local/cache_helper.dart';
import '../../../../core/data_provider/remote/dio_helper.dart';
import '../../../../core/errors/failures.dart';
import '../models/delivery_representative_model.dart';
import 'profile_repo.dart';

class ProfileRepoImpl implements ProfileRepo {
  @override
  Future<DeleteAccountResult> deleteAccount({required String? userId}) async {
    final id = userId?.trim();
    final token = DioHelper.authToken;
    if (id == null || id.isEmpty || token == null || token.trim().isEmpty) {
      return DeleteAccountResult.invalidSession;
    }

    try {
      const timeout = Duration(seconds: 30);
      final response = await DioHelper.dio.post<dynamic>(
        EndPoints.deleteAccount,
        data: {'Id': id, 'Type': 'DeliveryRepresentatives'},
        options: Options(
          connectTimeout: timeout,
          sendTimeout: timeout,
          receiveTimeout: timeout,
          followRedirects: false,
        ),
      );
      if (!_deletionSucceeded(response)) return DeleteAccountResult.failed;
    } on DioException catch (error) {
      return error.response?.statusCode == 401
          ? DeleteAccountResult.invalidSession
          : DeleteAccountResult.failed;
    }

    // A delayed response must never sign out a different session.
    if (DioHelper.authToken != token) return DeleteAccountResult.invalidSession;
    DioHelper.clearToken();
    Constants.token = '';
    try {
      if (await CacheHelper.removeData(key: Constants.tokenKey)) {
        return DeleteAccountResult.deleted;
      }
    } on Exception {
      // The account is already deleted. Do not offer to submit it again.
    }
    return DeleteAccountResult.localCleanupFailed;
  }

  bool _deletionSucceeded(Response<dynamic> response) {
    if (response.statusCode == 204) return true;
    if (response.statusCode != 200) return false;
    final data = response.data;
    if (data == null || data == true) return true;
    if (data is String) {
      return const {
        '',
        'true',
        'ok',
        'success',
      }.contains(data.trim().toLowerCase());
    }
    if (data is Map) {
      final success =
          data['Success'] ??
          data['success'] ??
          data['IsSuccess'] ??
          data['isSuccess'] ??
          data['Succeeded'] ??
          data['succeeded'];
      return success == true;
    }
    return false;
  }

  @override
  Future<Either<Failure, DeliveryRepresentativeModel>> getCurrentUser() async {
    try {
      final response = await DioHelper.getData(url: EndPoints.getCurrentUser);
      if (response.statusCode == 200) {
        return Right(DeliveryRepresentativeModel.fromJson(response.data));
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
      return Left(ServerFailure(e.toString()));
    }
  }
}
