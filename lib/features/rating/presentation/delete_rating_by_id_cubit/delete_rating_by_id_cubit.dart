
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/rating_repo.dart';
import 'delete_rating_by_id_state.dart';
class DeleteRatingByIdCubit extends Cubit<DeleteRatingByIdState>{
  final RatingRepo ratingRepo;
  DeleteRatingByIdCubit(this.ratingRepo):super(DeleteRatingByIdInitial());
  Future<void>deleteRatingById({required int id})async{
    emit(DeleteRatingByIdLoading());
    var result = await ratingRepo.deleteRating(ratingId: id);
    result.fold((failure) => emit(DeleteRatingByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeleteRatingByIdSuccess()));
  }

}