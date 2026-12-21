import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../../../core/errors/failures.dart';
import '../../../../../core/constants/constants.dart';
import '../../../../../core/constants/endpoint.dart';
import '../../../../../core/data_provider/remote/dio_helper.dart';
import '../../../../branch_service/data/repos/branch_service_repos/branch_service_repos.dart';
import '../../models/branch_model.dart';
import 'branch_repos.dart';

class BranchRepoImpl implements BranchRepo {
  @override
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
  Future<Either<Failure, int>> getBranchCount({required String filter}) async{
    // TODO: implement getBranchCount
    var response = await DioHelper.getData(
      // Branch/GetCount?filter=0
        url: "${EndPoints.getBranchCount}$filter"
      // ,token: Constants.token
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
    List<BranchModel>getAllPaginatedBranchList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getAllPaginatedBranch}filter=$filter&page=$pageNumber&pageSize=$pageSize'
     //  , token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getAllPaginatedBranchList.add(BranchModel.fromJson(branch));
        }
        return Right(getAllPaginatedBranchList);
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
  }

  @override
  Future<Either<Failure, BranchModel>> getLaundryByBranchId({required int branchId}) async{
    // TODO: implement getLaundryByBranchId
    BranchModel branchModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getLaundryByBranchId}$branchId');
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
  Future<Either<Failure, List<BranchModel>>> getAllPaginatedBranchByLocation({required double longitude, required double latitude,required int pageSize,required int pageNumber}) async{
    // TODO: implement getAllPaginatedBranchByLocation
    List<BranchModel>getAllPaginatedBranchByLocationList = [];
    var response = await DioHelper.getData(
      //  filter=$filter&page=$pageNumber&pageSize=$pageSize
        url: '${EndPoints.getAllPaginatedBranchByLocation}latitude=$latitude&longitude=$longitude&page=$pageNumber&pageSize=$pageSize'
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getAllPaginatedBranchByLocationList.add(BranchModel.fromJson(branch));
        }
        return Right(getAllPaginatedBranchByLocationList);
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
  Future<Either<Failure, int>> getBranchCountByLocation({required double longitude, required double latitude}) async{
    // TODO: implement getBranchCountByLocation
    var response = await DioHelper.getData(
      // latitude=1.0&longitude=2.0
        url: '${EndPoints.getBranchCountByLocation}latitude=$latitude&longitude=$longitude'
      // ,token: Constants.token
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
  Future<Either<Failure, List<BranchModel>>> getAllBranchByServiceId({required int serviceId}) async{
    // TODO: implement getAllBranchByServiceId
    List<BranchModel>getBranchByServiceIdList = [];
    var response = await DioHelper.getData(url: '${EndPoints.getAllBranchByServiceId}$serviceId',
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getBranchByServiceIdList.add(BranchModel.fromJson(branch));
        }
        return Right(getBranchByServiceIdList);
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

}
/* @override
  Future<Either<Failure, void>> deleteBranchService({required int branchServiceId}) {
    // TODO: implement deleteBranchService
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<BranchServiceModel>>> getAllBranchService() {
    // TODO: implement getAllBranchService
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, BranchServiceModel>> getBranchServiceById({required int ID}) {
    // TODO: implement getBranchServiceById
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, int>> getBranchServiceCount() {
    // TODO: implement getBranchServiceCount
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<BranchServiceModel>>> getFilteredBranchService({required int pageSize, required int pageNumber}) {
    // TODO: implement getFilteredBranchService
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> insertBranchService({required BranchServiceModel branchServiceModel}) {
    // TODO: implement insertBranchService
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> updateBranchService({required BranchServiceModel branchServiceUpdateInputModel}) {
    // TODO: implement updateBranchService
    throw UnimplementedError();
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
  }*/*/*/
