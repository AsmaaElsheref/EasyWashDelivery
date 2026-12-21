/*import 'package:easy_localization/easy_localization.dart';
import 'package:easy_washing_user/feature/auth/presentation/manager/sign_up_cubit/sign_up_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repos/auth_repo.dart';

class SignUpCubit extends Cubit<SignUpState>{
  AuthRepo authRepo;
  SignUpCubit(this.authRepo):super(SignUpInitial());
  Future<void> signUp({required UserModel signUpModel}) async {
    emit(SignUpLoading());

    var result = await authRepo.signUp(signUpInputModel: signUpModel);

    result.fold(
          (failure) {
        emit(SignUpFailure(errMessage: failure.errorMessage));
      },
          (response) {
        print("✅ Token: $response");
        // هنا response هو token نفسه
        if (response != null && response.isNotEmpty) {
          emit(SignUpSuccess(token: response));
        } else {
          emit(SignUpFailure(errMessage: "Token is empty"));
        }
      },
    );
  }

}*/
/*Future<void> signUp({required UserModel signUpModel}) async {
    emit(SignUpLoading());
    var result = await authRepo.signUp(signUpInputModel:signUpModel );
    result.fold(
            (failure) {
          // Network/server error → emit failure
          emit(SignUpFailure(errMessage:failure.errorMessage));
        },
            (result) {
              final token = result.token;
          if (token != null && token.isNotEmpty) {
            // ✅ Only student is considered success
            emit(SignUpSuccess(token: token));
          } else {
            // ❌ Role not student → emit failure
            emit(SignUpFailure(errMessage: "تم رفض التسجيل:".tr()));
          }
        }

    );
    /*result.fold(
          (failure) => emit(SignUpFailure(errMessage: failure.errorMessage)),
          (_) => emit(SignUpSuccess()),
    );*/
  }*/