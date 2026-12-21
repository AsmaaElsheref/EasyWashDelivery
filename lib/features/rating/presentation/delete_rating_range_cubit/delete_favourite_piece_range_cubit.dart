
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/rating_model.dart';
import '../../data/repos/rating_repo.dart';
import 'delete_rating_range_state.dart';
class DeleteRatingRangeCubit extends Cubit<DeleteRatingRangeState>{
  final RatingRepo ratingRepo;
  DeleteRatingRangeCubit(this.ratingRepo):super(DeleteRatingRangeInitial());
  Future<void>DeleteRatingRange({required List<RatingModel> ratingList})async{
    emit(DeleteRatingRangeLoading());
    var result = await ratingRepo.deleteRatingRange(ratingList: ratingList);
    result.fold((failure) => emit(DeleteRatingRangeFailure(errMessage: failure.errorMessage)), (_) => emit(DeleteRatingRangeSuccess()));
  }

}