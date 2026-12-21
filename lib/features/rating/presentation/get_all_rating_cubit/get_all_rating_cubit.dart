
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/rating_repo.dart';
import 'get_all_rating_state.dart';
class GetAllRatingCubit extends Cubit<GetAllRatingState>{
  final RatingRepo ratingRepo;
  GetAllRatingCubit(this.ratingRepo):super(GetAllRatingInitial());
  Future<void>getAllRating()async{
    emit(GetAllRatingLoading());
    var result = await  ratingRepo.getAllRating();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllRatingFailure(errMessage: failure.errorMessage)), (getAllRating) => emit(GetAllRatingSuccess(ratingList: getAllRating)));
  }
}