import 'package:app/features/rating/presentation/update_rating_cubit/update_rating_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/rating_model.dart';
import '../../data/repos/rating_repo.dart';
class UpdateRatingCubit extends Cubit<UpdateRatingState>{
  RatingRepo ratingRepo;
  UpdateRatingCubit(this.ratingRepo):super(UpdateRatingInitial());

  Future<void> updateFavouritePiece({required RatingModel ratingUpdateInputModel}) async {
    emit(UpdateRatingLoading());
    var result = await ratingRepo.updateRating(ratingUpdateInputModel:ratingUpdateInputModel);
    result.fold(
          (failure) => emit(UpdateRatingFailure(errMessage: failure.errorMessage)),
          (_) => emit(UpdateRatingSuccess()),
    );
  }
/*void acceptUser(AcceptedRequests acceptedRequest) {
    final updatedPending = List<AcceptedRequests>.from(state.campingGroupByIDModel.pendingRequests!)
      ..removeWhere((element) => element.id == acceptedRequest.id);

    final updatedAccepted = List<AcceptedRequests>.from(state.campingGroupByIDModel.acceptedRequests ?? [])
      ..add(acceptedRequest);

    final updatedModel = state.campingGroupByIDModel.copyWith(
      pendingRequests: updatedPending,
      acceptedRequests: updatedAccepted,
    );

    emit(CampingGroupByIDSuccess(updatedModel));
  }*/
}