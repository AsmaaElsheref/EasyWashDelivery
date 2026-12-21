
import '../../data/models/rating_model.dart';

abstract class GetRatingByIdState{}
class GetRatingByIdInitial extends GetRatingByIdState{}
class GetRatingByIdLoading extends GetRatingByIdState{}
class GetRatingByIdSuccess extends  GetRatingByIdState{
  final RatingModel ratingModelByIDModel ;
  GetRatingByIdSuccess({required this.ratingModelByIDModel});
}
class GetRatingByIdFailure extends GetRatingByIdState{
  final String errMessage;
  GetRatingByIdFailure({required this.errMessage});
}