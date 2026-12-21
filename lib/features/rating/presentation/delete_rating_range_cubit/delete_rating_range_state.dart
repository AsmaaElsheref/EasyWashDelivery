abstract class DeleteRatingRangeState{}
class DeleteRatingRangeInitial extends DeleteRatingRangeState{}
class DeleteRatingRangeLoading extends DeleteRatingRangeState{}
class DeleteRatingRangeSuccess extends DeleteRatingRangeState{}
class DeleteRatingRangeFailure extends DeleteRatingRangeState{
  final String errMessage;
  DeleteRatingRangeFailure({required this.errMessage});
}