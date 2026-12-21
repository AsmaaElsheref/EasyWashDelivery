abstract class DeleteRatingByIdState{}
class DeleteRatingByIdInitial extends DeleteRatingByIdState{}
class DeleteRatingByIdLoading extends DeleteRatingByIdState{}
class DeleteRatingByIdSuccess extends DeleteRatingByIdState{}
class DeleteRatingByIdFailure extends DeleteRatingByIdState{
  final String errMessage;
  DeleteRatingByIdFailure({required this.errMessage});
}