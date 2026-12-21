import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../../../core/errors/failures.dart';
import '../models/rating_model.dart';
abstract class RatingRepo{
  Future<Either<Failure,RatingModel>>getRatingById({required int ratingId});
  Future<Either<Failure,List<RatingModel>>>getAllRating();
  Future<Either<Failure,RatingModel>>getRatingByBranchIdForCurrentUser({required int ratingId});
  // Future<Either<Failure,List<FavouritePiece>>>getAllFavouritePieceForCurrentUser();
  Future<Either<Failure,void>>insertRating({required RatingModel ratingModel});
  Future<Either<Failure,void>>insertRatingForCurrentUser({required RatingModel ratingModel});
  Future<Either<Failure,void>>updateRating({required RatingModel ratingUpdateInputModel});
  Future<Either<Failure,void>>deleteRatingRange({required List<RatingModel>ratingList});
  Future<Either<Failure,void>>deleteRating({required int ratingId});

}