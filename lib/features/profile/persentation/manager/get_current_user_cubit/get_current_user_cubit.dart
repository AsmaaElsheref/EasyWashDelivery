import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:app/features/profile/data/profile_repo/profile_repo.dart';
import 'get_current_user_state.dart';

class GetCurrentUserCubit extends Cubit<GetCurrentUserState> {
  final ProfileRepo profileRepo;

  GetCurrentUserCubit(this.profileRepo) : super(GetCurrentUserInitial());

  Future<DeleteAccountResult> deleteCurrentAccount() async {
    if (state is! GetCurrentUserSuccess) {
      await getCurrentUser();
    }
    final current = state;
    if (current is! GetCurrentUserSuccess) return DeleteAccountResult.failed;
    return profileRepo.deleteAccount(userId: current.representative.userId);
  }

  Future<void> getCurrentUser() async {
    emit(GetCurrentUserLoading());
    final result = await profileRepo.getCurrentUser();
    result.fold(
      (failure) =>
          emit(GetCurrentUserFailure(errMessage: failure.errorMessage)),
      (representative) =>
          emit(GetCurrentUserSuccess(representative: representative)),
    );
  }
}
