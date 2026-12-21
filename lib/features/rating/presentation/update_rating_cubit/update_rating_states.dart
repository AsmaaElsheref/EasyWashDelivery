abstract class UpdateRatingState{}
class UpdateRatingInitial extends UpdateRatingState{}
class UpdateRatingLoading extends UpdateRatingState{}
class UpdateRatingSuccess extends UpdateRatingState{

}
class UpdateRatingFailure extends UpdateRatingState{
  final String errMessage;
  UpdateRatingFailure({required this.errMessage});
}