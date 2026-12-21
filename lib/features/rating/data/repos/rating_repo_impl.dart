import 'package:app/features/rating/data/repos/rating_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../core/constants/constants.dart';
import '../../../../../core/constants/endpoint.dart';
import '../../../../../core/data_provider/remote/dio_helper.dart';
import '../../../../core/errors/failures.dart';
import '../models/rating_model.dart';

class RatingRepoImpl implements  RatingRepo {
  @override
  Future<Either<Failure, void>> deleteRating({required int ratingId}) async{
    // TODO: implement deleteRating
    var response = await DioHelper.putData(
        url: '${EndPoints.deleteRating}$ratingId'
        //,token: Constants.token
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

  @override
  Future<Either<Failure, void>> deleteRatingRange({required List<RatingModel> ratingList})async{
    // TODO: implement deleteRatingRange
    try {
      var response = await DioHelper.putListData(
        url: EndPoints.deleteRatingRange,
        //     token: Constants.token,
        data: ratingList.map((e) => e.toJson()).toList(),
      );

      if (response.statusCode == 200) {
        print(ratingList);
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
  Future<Either<Failure, List<RatingModel>>> getAllRating() async{
    // TODO: implement getAllRating
    List<RatingModel>getRatingList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllRating
      //   ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var rating in response.data) {
          getRatingList.add(RatingModel.fromJson(rating));
        }
        return Right(getRatingList);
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
  Future<Either<Failure, RatingModel>> getRatingById({required int ratingId}) async{
    // TODO: implement getRatingById
    RatingModel ratingByIdModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getRatingById}$ratingId');
    try {
      if (response.statusCode == 200) {
        ratingByIdModel = RatingModel.fromJson(response.data);
        return Right(ratingByIdModel);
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
  Future<Either<Failure, void>> insertRating({required RatingModel ratingModel}) async{
    // TODO: implement insertRating
    var response = await DioHelper.postData(
        url: EndPoints.insertRating,
        data: ratingModel.toJson(),
      //    token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(ratingModel);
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
  Future<Either<Failure, void>> insertRatingForCurrentUser({required RatingModel ratingModel}) async{
    // TODO: implement insertRatingForCurrentUser
    var response = await DioHelper.postData(
        url: EndPoints.insertRatingForCurrentUser,
        data: ratingModel.toJson(),
      //   token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(ratingModel);
        return Right(ratingModel);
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
  Future<Either<Failure, void>> updateRating({required RatingModel ratingUpdateInputModel}) async{
    // TODO: implement updateRating
    var response = await DioHelper.putData(
        url: EndPoints.updateRating,
        data: ratingUpdateInputModel.toJson(),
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
  Future<Either<Failure, RatingModel>> getRatingByBranchIdForCurrentUser({required int ratingId}) async{
    // TODO: implement getRatingByBranchIdForCurrentUser
    RatingModel ratingByIdModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getRatingByBranchIdForCurrentUser}$ratingId'
      //  ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        ratingByIdModel = RatingModel.fromJson(response.data);
        return Right(ratingByIdModel);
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
  Future<Either<Failure, void>> deleteFavouriteLaundryRange({required List<FavouriteLaundry> favouriteLaundryList}) async{
    // TODO: implement deleteFavouriteLaundryRange
    try {
      var response = await DioHelper.putListData(
        url: EndPoints.deleteFavouriteLaundryRange,
        token: Constants.token,
        data: favouriteLaundryList.map((e) => e.toJson()).toList(),
      );

      if (response.statusCode == 200) {
        print(favouriteLaundryList);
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
  Future<Either<Failure, void>> deleteFavouriteLaundry({required int favouriteLaundryId}) async{
    // TODO: implement deleteFavouriteLaundry
    var response = await DioHelper.putData(
        url: '${EndPoints.deleteFavouriteLaundry}$favouriteLaundryId',token: Constants.token);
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
  Future<Either<Failure, List<FavouriteLaundry>>> getAllFavouriteLaundry({required double latitude, required double longitude}) async{
    // TODO: implement getAllFavouriteLaundry
    List<FavouriteLaundry>getFavouriteLaundryList = [];
    var response = await DioHelper.getData(url: '${EndPoints.getAllFavouriteLaundry}$latitude/$longitude'
        ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getFavouriteLaundryList.add(FavouriteLaundry.fromJson(branch));
        }
        return Right(getFavouriteLaundryList);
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
  Future<Either<Failure, List<FavouriteLaundry>>> getAllFavouriteLaundryForCurrentUser({required double latitude, required double longitude}) async{
    // TODO: implement getAllFavouriteLaundryForCurrentUser
    List<FavouriteLaundry>getFavouriteLaundryList = [];
    var response = await DioHelper.getData(url:'${EndPoints.getAllFavouriteLaundryForCurrentUser}$latitude/$longitude'
        ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var favouriteLaundry in response.data) {
          getFavouriteLaundryList.add(FavouriteLaundry.fromJson(favouriteLaundry));
        }
        return Right(getFavouriteLaundryList);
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
  Future<Either<Failure, FavouriteLaundry>> getFavouriteLaundryById({required int favouriteLaundryId}) async{
    // TODO: implement getFavouriteLaundryById
    FavouriteLaundry favouriteLaundryByIdModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getFavouriteLaundryById}$favouriteLaundryId');
    try {
      if (response.statusCode == 200) {
        favouriteLaundryByIdModel = FavouriteLaundry.fromJson(response.data);
        return Right(favouriteLaundryByIdModel);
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
  Future<Either<Failure, void>> insertFavouriteLaundry({required FavouriteLaundry favouriteLaundry}) async{
    // TODO: implement insertFavouriteLaundry
    var response = await DioHelper.postData(
        url: EndPoints.insertFavouriteLaundry,
        data: favouriteLaundry.toJson(),
        token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(favouriteLaundry);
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
  Future<Either<Failure, FavouriteLaundry>> insertFavouriteLaundryForCurrentUser({required FavouriteLaundry favouriteLaundry}) async{
    // TODO: implement insertFavouriteLaundryForCurrentUser
    var response = await DioHelper.postData(
        url: EndPoints.insertFavouriteLaundryForCurrentUser,
        data: favouriteLaundry.toJson(),
        token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(favouriteLaundry);
        return Right(favouriteLaundry);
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
  Future<Either<Failure, void>> updateFavouriteLaundry({required FavouriteLaundry favouriteLaundryUpdateInputModel}) async{
    // TODO: implement updateFavouriteLaundry
    var response = await DioHelper.putData(
        url: EndPoints.updateFavouriteLaundry,
        data: favouriteLaundryUpdateInputModel.toJson(),
        token: Constants.token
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
  Future<Either<Failure, void>> deleteFavouritePieceRange({required List<FavouritePiece> favouritePieceList}) async{
    // TODO: implement deleteFavouritePieceRange
    try {
      var response = await DioHelper.putListData(
        url: EndPoints.deleteFavouriteLaundryRange,
        token: Constants.token,
        data: favouritePieceList.map((e) => e.toJson()).toList(),
      );

      if (response.statusCode == 200) {
        print(favouritePieceList);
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
  Future<Either<Failure, List<FavouritePiece>>> getAllFavouritePiece() async{
    // TODO: implement getAllFavouritePiece
    List<FavouritePiece>getFavouritePieceList = [];
    var response = await DioHelper.getData(url: EndPoints.getAllFavouritePiece
        ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getFavouritePieceList.add(FavouritePiece.fromJson(branch));
        }
        return Right(getFavouritePieceList);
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
  Future<Either<Failure, List<FavouritePiece>>> getAllFavouritePieceForCurrentUser() async{
    // TODO: implement getAllFavouritePieceForCurrentUser
    List<FavouritePiece>getFavouritePieceList = [];
    var response = await DioHelper.getData(url:EndPoints.getAllFavouritePieceForCurrentUser
        ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var favouritePiece in response.data) {
          getFavouritePieceList.add(FavouritePiece.fromJson(favouritePiece));
        }
        return Right(getFavouritePieceList);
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
  Future<Either<Failure, FavouritePiece>> getFavouritePieceById({required int favouritePieceId}) async{
    // TODO: implement getFavouritePieceById
    FavouritePiece favouritePieceByIdModel;
    var response = await DioHelper.getData(
        url: '${EndPoints.getFavouriteLaundryById}$favouritePieceId');
    try {
      if (response.statusCode == 200) {
        favouritePieceByIdModel = FavouritePiece.fromJson(response.data);
        return Right(favouritePieceByIdModel);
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
  Future<Either<Failure, void>> insertFavouritePiece({required FavouritePiece favouritePiece}) async{
    // TODO: implement insertFavouritePiece
    var response = await DioHelper.postData(
        url: EndPoints.insertFavouritePiece,
        data: favouritePiece.toJson(),
        token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(favouritePiece);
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
  Future<Either<Failure, void>> insertFavouritePieceForCurrentUser({required FavouritePiece favouritePiece}) async{
    // TODO: implement insertFavouritePieceForCurrentUser
    var response = await DioHelper.postData(
        url: EndPoints.insertFavouritePieceForCurrentUser,
        data: favouritePiece.toJson(),
        token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(favouritePiece);
        return Right(favouritePiece);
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
  Future<Either<Failure, void>> updateFavouritePiece({required FavouritePiece favouritePieceUpdateInputModel}) async{
    // TODO: implement updateFavouritePiece
    var response = await DioHelper.putData(
        url: EndPoints.updateFavouritePiece,
        data: favouritePieceUpdateInputModel.toJson(),
        token: Constants.token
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
  Future<Either<Failure, void>> deleteFavouritePiece({required int favouritePieceId}) async{
    // TODO: implement deleteFavouritePiece
    var response = await DioHelper.putData(
        url: '${EndPoints.deleteFavouritePiece}$favouritePieceId',token: Constants.token);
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
  }*/
}