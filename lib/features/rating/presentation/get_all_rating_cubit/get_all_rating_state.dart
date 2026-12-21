
import '../../data/models/rating_model.dart';
abstract class GetAllRatingState {}
class GetAllRatingInitial extends GetAllRatingState {}
class GetAllRatingLoading extends GetAllRatingState {}
class GetAllRatingSuccess extends GetAllRatingState {
  List<RatingModel>ratingList;
  GetAllRatingSuccess({required this.ratingList});
}
class GetAllRatingFailure extends GetAllRatingState {
  final String errMessage;
  GetAllRatingFailure({required this.errMessage});
}