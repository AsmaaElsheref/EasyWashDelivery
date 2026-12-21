
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/rating_model.dart';
import '../../data/repos/rating_repo.dart';
import 'insert_rating_for_current_user_states.dart';

class InsertRatingForCurrentUserCubit extends Cubit<InsertRatingForCurrentUserState>{
  RatingRepo ratingRepo;
  InsertRatingForCurrentUserCubit(this.ratingRepo):super(InsertRatingForCurrentUserInitial());
  Future<void> insertRatingForCurrentUser({required RatingModel ratingModel}) async {
    emit(InsertRatingForCurrentUserLoading());
    var result = await ratingRepo.insertRatingForCurrentUser(ratingModel: ratingModel);
    result.fold(
          (failure) => emit(InsertRatingForCurrentUserFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertRatingForCurrentUserSuccess()),
    );
  }
}