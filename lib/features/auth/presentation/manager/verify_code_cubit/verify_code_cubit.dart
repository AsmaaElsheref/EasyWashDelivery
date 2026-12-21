import 'package:app/features/auth/presentation/manager/verify_code_cubit/verify_code_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/verify_code_input_model.dart';
import '../../../data/repos/auth_repo.dart';
class VerifyDeliveryCodeCubit extends Cubit<VerifyDeliveryCodeState> {
  final AuthRepo authRepo;
  bool _isLoggingIn = false;

  VerifyDeliveryCodeCubit(this.authRepo) : super(VerifyDeliveryCodeInitial());

  Future<void> verifyCode({required VerifyDeliveryCodeInputModel verifyCodeInputModel}) async {
    if (_isLoggingIn) return;
    _isLoggingIn = true;

    emit(VerifyDeliveryCodeLoading());

    final result = await authRepo.verify(verifyCodeInputModel: verifyCodeInputModel);

    result.fold(
            (failure) {
          // Network/server error → emit failure
          emit(VerifyDeliveryCodeFailure(errorMessage:failure.errorMessage));
        },
            (verifyCodeModel) {
          final token = verifyCodeModel.token;
          if (token != null && token.isNotEmpty) {
            // ✅ Only student is considered success
            emit(VerifyDeliveryCodeSuccess(token: token));
          } else {
            // ❌ Role not student → emit failure
            emit(VerifyDeliveryCodeFailure(errorMessage: "تم رفض الدخول:".tr()));
          }
        }

    );

    _isLoggingIn = false;
  }
}
