
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/rating_repo.dart';
import 'my_branch_rating_state.dart';
class GetRatingByBranchIdForCurrentUserCubit extends Cubit<GetRatingByBranchIdForCurrentUserState>{
  final RatingRepo ratingRepo;
  GetRatingByBranchIdForCurrentUserCubit(this.ratingRepo):super(GetRatingByBranchIdForCurrentUserInitial());
  Future<void>getRatingByBranchIdForCurrentUser({required int ID})async{
    emit(GetRatingByBranchIdForCurrentUserLoading());
    var result = await ratingRepo.getRatingByBranchIdForCurrentUser(ratingId: ID);
    result.fold((failure) => emit(GetRatingByBranchIdForCurrentUserFailure(errMessage: failure.errorMessage)), (getRatingByBranchIdForCurrentUserModel) => emit(GetRatingByBranchIdForCurrentUserSuccess(ratingModelByIDModel: getRatingByBranchIdForCurrentUserModel)));
  }
}