import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../../../core/errors/failures.dart';
import '../../../../../core/constants/constants.dart';
import '../../../../../core/constants/endpoint.dart';
import '../../../../../core/data_provider/remote/dio_helper.dart';
import '../../models/branch_service_model.dart';
import 'branch_service_repos.dart';

class BranchServiceRepoImpl implements BranchServiceRepo {
  @override
  Future<Either<Failure, void>> deleteBranchService({required int branchServiceId}) {
    // TODO: implement deleteBranchService
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<BranchServiceModel>>> getAllBranchService() async{
    // TODO: implement getAllBranchService
    List<BranchServiceModel>getBranchServiceList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllBranchService
      //  ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branchService in response.data) {
          getBranchServiceList.add(BranchServiceModel.fromJson(branchService));
        }
        return Right(getBranchServiceList);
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
  Future<Either<Failure, BranchServiceModel>> getBranchServiceById({required int ID}) async{
    // TODO: implement getBranchServiceById
    BranchServiceModel branchServiceModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getBranchServiceById}$ID');
    try {
      if (response.statusCode == 200) {
        branchServiceModel = BranchServiceModel.fromJson(response.data);
        return Right(branchServiceModel);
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
  Future<Either<Failure, int>> getBranchServiceCount() async{
    // TODO: implement getBranchServiceCount
    var response = await DioHelper.getData(
        url: EndPoints.getBranchServiceCount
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

  /*@override
  Future<Either<Failure, List<BranchServiceModel>>> getFilteredBranchService({required int pageSize, required int pageNumber}) {
    // TODO: implement getFilteredBranchService
    throw UnimplementedError();
  }*/

  @override
  Future<Either<Failure, void>> insertBranchService({required BranchServiceModel branchServiceModel}) async{
    // TODO: implement insertBranchService
    var response = await DioHelper.postData(
        url: EndPoints.insertBranchService,
        data: branchServiceModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(branchServiceModel);
        return const Right(null);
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
  Future<Either<Failure, void>> updateBranchService({required BranchServiceModel branchServiceUpdateInputModel}) async{
    // TODO: implement updateBranchService
    var response = await DioHelper.postData(
        url: EndPoints.updateBranchService,
        data: branchServiceUpdateInputModel.toJson(),
     //   token: Constants.token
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
  }

  @override
  Future<Either<Failure, List<BranchServiceModel>>> getAllPaginatedBranchService({required int pageSize, required int pageNumber, required String filter}) async{
    // TODO: implement getAllPaginatedBranchService
    List<BranchServiceModel>getAllPaginatedBranchServiceList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getAllPaginatedBranchService}filter=$filter&page=$pageNumber&pageSize=$pageSize'
      //  , token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branchService in response.data) {
          getAllPaginatedBranchServiceList.add(BranchServiceModel.fromJson(branchService));
        }
        return Right(getAllPaginatedBranchServiceList);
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
  Future<Either<Failure, List<BranchServiceModel>>> getBranchServicesByServiceId({required int serviceId}) async {
    // TODO: implement getBranchServicesByServiceId
    List<BranchServiceModel>getBranchServiceListByServiceId = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getBranchServiceByServiceId}$serviceId'
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branchService in response.data) {
          getBranchServiceListByServiceId.add(
              BranchServiceModel.fromJson(branchService));
        }
        return Right(getBranchServiceListByServiceId);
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
    /* @override
  Future<Either<Failure, List<CertificateModel>>> getAllCertificate() async{
    // TODO: implement getAllCertificate
    List<CertificateModel>getCertificateList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllCertificates,token: Constants.token);
    try {
      if (response.statusCode == 200) {
        for (var certificate in response.data) {
          getCertificateList.add(CertificateModel.fromJson(certificate));
        }
        return Right(getCertificateList);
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
// getCertificateById
  @override
  Future<Either<Failure, CertificateModel>> getCertificateById({required int ID}) async{
    // TODO: implement getCertificateById
    CertificateModel certificateModel;
    // TODO: implement getCampingGroupById
    var response = await DioHelper.getData(
        url: '${EndPoints.getCertificateById}$ID');
    try {
      if (response.statusCode == 200) {
        certificateModel = CertificateModel.fromJson(response.data);
        return Right(certificateModel);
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
  Future<Either<Failure, void>> deleteCertificate({required int certificateId}) async{
    // TODO: implement deleteCertificate
    var response = await DioHelper.getData(
        url: '${EndPoints.deleteCertificate}$certificateId',token: Constants.token);
    try {
      if (response.statusCode == 200) {
        // clientByIdModel = ClientByIdModel.fromJson(response.data);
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
  Future<Either<Failure, void>> insertCertificate({required CertificateModel certificateModel}) async{
    // TODO: implement insertCertificate
    var response = await DioHelper.postData(
        url: EndPoints.insertCertificate,
        data: certificateModel.toJson(),
        token: Constants.token);

    try {
      if (response.statusCode == 200) {
        print(certificateModel);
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
  Future<Either<Failure, void>> updateCertificate({required CertificateModel certificateUpdateInputModel}) async{
    // TODO: implement updateCertificate
    var response = await DioHelper.postData(
        url: EndPoints.updateCertificate,
        data: certificateUpdateInputModel.toJson(),
        token: Constants.token);

    try {
      if (response.statusCode == 200) {
        return Right(null);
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
  }

  @override
  Future<Either<Failure, int>> getCertificateCount() async{
    // TODO: implement getCertificateCount
    var response = await DioHelper.getData(
        url: EndPoints.getCertificateCount,token: Constants.token);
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
  Future<Either<Failure, List<CertificateModel>>> getFilteredCertificates({required int pageSize, required int pageNumber}) async{
    // TODO: implement getFilteredCertificates
    List<CertificateModel>getFilteredCertificateList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getFilteredCertificates}$pageSize/$pageNumber', token: Constants.token);
    try {
      if (response.statusCode == 200) {
        for (var exam in response.data) {
          getFilteredCertificateList.add(CertificateModel.fromJson(exam));
        }
        return Right(getFilteredCertificateList);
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
/*
  @override
  // {required int companyId}
  Future<Either<Failure,List<CountryModel>>> getAllCountries() async {
    // TODO: implement getAllCountries
    List<CountryModel>getCountriesList = [];
    var response = await DioHelper.getData(
      // $companyId
        url: EndPoints.getAllCountries);
    try {
      if (response.statusCode == 200) {
        for (var country in response.data) {
          getCountriesList.add(CountryModel.fromJson(country));
        }
        return Right(getCountriesList);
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
  Future<Either<Failure, CountryModel>> getCountryById({required int ID}) async {
    // TODO: implement getCountryById
    CountryModel countryModel;
    // TODO: implement getCampingGroupById
    var response = await DioHelper.getData(
        url: '${EndPoints.getCountryById}$ID');
    try {
      if (response.statusCode == 200) {
        countryModel = CountryModel.fromJson(response.data);
        return Right(countryModel);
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
  }*/*/
  }

  }