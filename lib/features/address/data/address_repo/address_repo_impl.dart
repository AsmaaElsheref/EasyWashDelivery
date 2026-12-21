import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../core/constants/constants.dart';
import '../../../../../core/constants/endpoint.dart';
import '../../../../../core/data_provider/remote/dio_helper.dart';
import '../../../../core/errors/failures.dart';
import '../models/address_model.dart';
import 'address_repo.dart';

class AddressRepoImpl implements AddressRepo {

  @override
  Future<Either<Failure, void>> deleteAddress({required int addressId}) async{
    // TODO: implement deleteAddress
    var response = await DioHelper.putData(
        url: '${EndPoints.deleteAddress}$addressId'
      // ,token: Constants.token
    );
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
   /*@override
  Future<Either<Failure, int>> getAddressCount() {
    // TODO: implement getAddressCount
    throw UnimplementedError();
  }
  @override
  Future<Either<Failure, List<AddressModel>>> getAllPaginatedAddress({required int pageSize, required int pageNumber, required String filter}) async{
    // TODO: implement getAllPaginatedAddress
    List<AddressModel>getAllPaginatedAddressList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getAllPaginatedCategories}filter=$filter&page=$pageNumber&pageSize=$pageSize'
      //  , token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var address in response.data) {
          getAllPaginatedAddressList.add(AddressModel.fromJson(address));
        }
        return Right(getAllPaginatedAddressList);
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
  Future<Either<Failure, AddressModel>> getAddressById({required int id}) async{
    // TODO: implement getAddressById
    AddressModel addressModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getAddressById}$id'
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        addressModel = AddressModel.fromJson(response.data);
        return Right(addressModel);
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
  Future<Either<Failure, List<AddressModel>>> getAllAddress() async{
    // TODO: implement getAllAddress
    List<AddressModel>getAddressList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllAddress
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var address in response.data) {
          getAddressList.add(AddressModel.fromJson(address));
        }
        return Right(getAddressList);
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
  Future<Either<Failure, void>> insertAddress({required AddressModel addressModel}) async{
    // TODO: implement insertAddress
    var response = await DioHelper.postData(
      url: EndPoints.insertAddress,
      data: addressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(addressModel);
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
  Future<Either<Failure, void>> updateAddress({required AddressModel addressUpdateInputModel}) async{
    // TODO: implement updateAddress
    var response = await DioHelper.putData(
      url: EndPoints.updateAddress,
      data: addressUpdateInputModel.toJson(),
      // ,token: Constants.token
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
  Future<Either<Failure, AddressModel>> insertAddressAndReturnId({required AddressModel insertAddressModel}) async{
    // TODO: implement insertAddressAndReturnId
    var response = await DioHelper.postData(
        url: EndPoints.insertAddressAndReturnId,
        data: insertAddressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        final AddressModel returnedModel =
        AddressModel.fromJson(response.data); // ✅ HERE

        print('Returned addressId: ${returnedModel.id}');

        return Right(returnedModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AddressModel>>> getAllAddressByCurrentUser() async{
    // TODO: implement getAllAddressByCurrentUser
    List<AddressModel>getAddressByCurrentUserList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllAddressByCurrentUser
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var address in response.data) {
          getAddressByCurrentUserList.add(AddressModel.fromJson(address));
        }
        return Right(getAddressByCurrentUserList);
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
  Future<Either<Failure, void>> insertAddressForCurrentUser({required AddressModel addressModel}) async{
    // TODO: implement insertAddressForCurrentUser
    var response = await DioHelper.postData(
        url: EndPoints.insertAddressForCurrentUser,
        data: addressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(addressModel);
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
  Future<Either<Failure, AddressModel>> setAddressMain({required int id}) async{
    // TODO: implement setAddressMain
    AddressModel addressModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.setAddressMain}$id'
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        addressModel = AddressModel.fromJson(response.data);
        return Right(addressModel);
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
  Future<Either<Failure, AddressModel>> insertAddressAndReturnIdForCurrentUser({required AddressModel insertAddressModel}) async{
    // TODO: implement insertAddressAndReturnIdForCurrentUser
    var response = await DioHelper.postData(
        url: EndPoints.insertAddressAndReturnIdForCurrentUser,
        data: insertAddressModel.toJson(),
      // ,token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        final AddressModel returnedModel =
        AddressModel.fromJson(response.data); // ✅ HERE

        print('Returned addressId: ${returnedModel.id}');

        return Right(returnedModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
  /*@override
  Future<Either<Failure, void>> deleteCategory({required int categoryId}) {
    // TODO: implement deleteCategory
    throw UnimplementedError();
  }
  @override
  Future<Either<Failure, List<CategoryModel>>> getAllCategory() async{
    // TODO: implement getAllCategory
    List<CategoryModel>getCategoryList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllCategories
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var category in response.data) {
          getCategoryList.add(CategoryModel.fromJson(category));
        }
        return Right(getCategoryList);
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
  Future<Either<Failure, CategoryModel>> getCategoryById({required int id}) async{
    // TODO: implement getCategoryById
    CategoryModel categoryModel;
    // TODO: implement getCampingGroupById
    var response = await DioHelper.getData(
        url: '${EndPoints.getCategoryById}$id');
    try {
      if (response.statusCode == 200) {
        categoryModel = CategoryModel.fromJson(response.data);
        return Right(categoryModel);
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
  Future<Either<Failure, int>> getCategoryCount() async{
    // TODO: implement getCategoryCount
    var response = await DioHelper.getData(
        url: EndPoints.getCategoryCount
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
  Future<Either<Failure, List<CategoryModel>>> getAllPaginatedCategory({required int pageSize, required int pageNumber,required String filter}) async{
    // TODO: implement getFilteredCategory
    List<CategoryModel>getAllPaginatedCategoryList = [];
    var response = await DioHelper.getData(
        url: '${EndPoints.getAllPaginatedCategories}filter=$filter&page=$pageNumber&pageSize=$pageSize'
      //  , token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var exam in response.data) {
          getAllPaginatedCategoryList.add(CategoryModel.fromJson(exam));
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
  Future<Either<Failure, void>> insertCategory({required CategoryModel categoryModel}) async{
    // TODO: implement insertCategory
    var response = await DioHelper.postData(
      url: EndPoints.insertCategory,
      data: categoryModel.toJson(),
      //  token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(categoryModel);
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
  Future<Either<Failure, void>> updateCategory({required CategoryModel categoryUpdateInputModel}) async{
    // TODO: implement updateCategory
    var response = await DioHelper.putData(
      url: EndPoints.updateCategory,
      data: categoryUpdateInputModel.toJson(),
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

*/
}