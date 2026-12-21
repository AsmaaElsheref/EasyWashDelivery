abstract class InsertRatingState{}
class InsertRatingInitial extends InsertRatingState{}
class InsertRatingLoading extends InsertRatingState{}
class InsertRatingSuccess extends InsertRatingState{}
class InsertRatingFailure extends InsertRatingState{
  final String errMessage;
  InsertRatingFailure({required this.errMessage});
}
