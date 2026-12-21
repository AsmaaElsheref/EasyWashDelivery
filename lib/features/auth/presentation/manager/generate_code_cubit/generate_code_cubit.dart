import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repos/auth_repo.dart';
import 'generate_code_state.dart';
class GenerateCodeCubit extends Cubit<GenerateCodeState> {
  final AuthRepo authRepo;
  bool _isLoggingIn = false;

  GenerateCodeCubit(this.authRepo) : super(GenerateCodeInitial());
  Future<void> generateCode({required String phoneNumber}) async {
    if (_isLoggingIn) return;
    _isLoggingIn = true;

    emit(GenerateCodeLoading());

    final result = await authRepo.generateCode(phoneNumber: phoneNumber);

    result.fold(
          (failure) {
        emit(GenerateCodeFailure(errorMessage: failure.errorMessage));
      },
          (generateCodeModel) {
        // مع الـ OTP الحقيقي السيرفر مش بيرجّع الكود (الكود بيروح SMS/واتساب)،
        // فنجاح الطلب نفسه كفاية عشان نودّي المندوب لشاشة إدخال الكود.
        if (generateCodeModel.isSuccess) {
          emit(GenerateCodeSuccess(code: generateCodeModel.code ?? ''));
        } else {
          emit(GenerateCodeFailure(
            errorMessage: generateCodeModel.message ?? "تم رفض الدخول".tr(),
          ));
        }
      },
    );

    _isLoggingIn = false;
  }

  /*Future<void> generateCode({required String phoneNumber}) async {
    if (_isLoggingIn) return;
    _isLoggingIn = true;

    emit(GenerateCodeLoading());

    final result = await authRepo.generateCode(phoneNumber: phoneNumber);

    result.fold(
            (failure) {
          // Network/server error → emit failure
          emit(GenerateCodeFailure(errorMessage:failure.errorMessage));
        },
            (verifyCodeModel) {
          final code = verifyCodeModel.code;
          if (code != null && code.isNotEmpty) {
            // ✅ Only student is considered success
            emit(GenerateCodeSuccess(code: code));
          } else {
            // ❌ Role not student → emit failure
            emit(GenerateCodeFailure(errorMessage: "تم رفض الدخول:".tr()));
          }
        }

    );

    _isLoggingIn = false;
  }*/
}
