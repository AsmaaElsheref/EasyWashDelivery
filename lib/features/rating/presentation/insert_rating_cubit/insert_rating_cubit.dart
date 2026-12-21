
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/rating_model.dart';
import '../../data/repos/rating_repo.dart';
import 'insert_rating_states.dart';

class InsertRatingCubit extends Cubit<InsertRatingState>{
  RatingRepo ratingRepo;
  InsertRatingCubit(this.ratingRepo):super(InsertRatingInitial());
  Future<void> insertRating({required RatingModel ratingModel}) async {
    emit(InsertRatingLoading());
    var result = await ratingRepo.insertRating(ratingModel: ratingModel);
    result.fold(
          (failure) => emit(InsertRatingFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertRatingSuccess()),
    );
  }
}