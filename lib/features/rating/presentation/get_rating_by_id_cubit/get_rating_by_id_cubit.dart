
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/rating_repo.dart';
import 'get_rating_by_id_state.dart';
class GetRatingByIdCubit extends Cubit<GetRatingByIdState>{
  final RatingRepo ratingRepo;
  GetRatingByIdCubit(this.ratingRepo):super(GetRatingByIdInitial());
  Future<void>getRatingById({required int ID})async{
    emit(GetRatingByIdLoading());
    var result = await ratingRepo.getRatingById(ratingId: ID);
    result.fold((failure) => emit(GetRatingByIdFailure(errMessage: failure.errorMessage)), (getRatingByIdModel) => emit(GetRatingByIdSuccess(ratingModelByIDModel: getRatingByIdModel)));
  }
}