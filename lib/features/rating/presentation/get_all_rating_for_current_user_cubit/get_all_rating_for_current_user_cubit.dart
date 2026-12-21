/*import 'package:easy_washing_user/feature/branch_service/data/repos/branch_service_repos/branch_service_repos.dart';
import 'package:easy_washing_user/feature/favourites/data/repos/favourite_repo/favourite_repo.dart';
import 'package:easy_washing_user/feature/rating/data/repos/rating_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'get_all_rating_for_current_user_state.dart';
class GetAllRatingForCurrentUserCubit extends Cubit<GetAllRatingForCurrentUserState>{
  final RatingRepo ratingRepo;
  GetAllRatingForCurrentUserCubit(this.ratingRepo):super(GetAllRatingForCurrentUserInitial());
  Future<void>getAllRatingForCurrentUser()async{
    emit(GetAllRatingForCurrentUserLoading());
    var result = await  ratingRepo.getAllFavouritePieceForCurrentUser();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllFavouritePieceForCurrentUserFailure(errMessage: failure.errorMessage)), (getAllFavouritePieceForCurrentUser) => emit(GetAllFavouritePieceForCurrentUserSuccess(favouritePieceList: getAllFavouritePieceForCurrentUser)));
  }
}*/