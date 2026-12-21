

import '../../data/models/rating_model.dart';
abstract class GetRatingByBranchIdForCurrentUserState{}
class GetRatingByBranchIdForCurrentUserInitial extends GetRatingByBranchIdForCurrentUserState{}
class GetRatingByBranchIdForCurrentUserLoading extends GetRatingByBranchIdForCurrentUserState{}
class GetRatingByBranchIdForCurrentUserSuccess extends  GetRatingByBranchIdForCurrentUserState{
  final RatingModel ratingModelByIDModel ;
  GetRatingByBranchIdForCurrentUserSuccess({required this.ratingModelByIDModel});
}
class GetRatingByBranchIdForCurrentUserFailure extends GetRatingByBranchIdForCurrentUserState{
  final String errMessage;
  GetRatingByBranchIdForCurrentUserFailure({required this.errMessage});
}