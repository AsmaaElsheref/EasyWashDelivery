import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
/*import 'package:foodline/features/art_school/auth/data/models/art_school_login_model.dart';
import 'package:foodline/features/art_school/auth/data/models/art_school_sign_in_input_model.dart';*/
import '../../../../../../core/data_provider/local/cache_helper.dart';
import '../../../data/models/login_input_model.dart';
import '../../../data/repos/auth_repo.dart';
import 'login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/data_provider/local/cache_helper.dart';
import '../../../data/repos/auth_repo.dart';
import 'login_state.dart';
/*import 'package:foodline/features/art_school/auth/data/models/art_school_login_model.dart';
import 'package:foodline/features/art_school/auth/data/models/art_school_sign_in_input_model.dart';*/
/*void toggleCheckbox() {
    rememberMe = !rememberMe;
    emit(CheckboxReminderState());
  }*/
/// Load saved credentials using CacheHelper
/* Future<void> loadSavedCredentials() async {
    rememberMe = CacheHelper.get(key: 'remember_me') ?? false;
    if (rememberMe) {
      String? savedEmail = CacheHelper.get(key: 'email');
      String? savedPassword = CacheHelper.get(key: 'password');

      if (savedEmail != null && savedPassword != null) {
        emailController.text = savedEmail;
        passwordController.text = savedPassword;
      }/*else{
        emailController.text ="";
        passwordController.text ="";
      }*/
    }
    emit(CredentialsLoadedState());
  }*/
/* Future<void> loadSavedCredentials() async {
    rememberMe = CacheHelper.get(key: 'remember_me') ?? false;
    if (rememberMe) {
      String? savedEmail = CacheHelper.get(key: 'email');
      String? savedPassword = CacheHelper.get(key: 'password');

      if (savedEmail != null && savedPassword != null) {
        emailController.text = savedEmail;
        passwordController.text = savedPassword;
      }
    }
    emit(CredentialsLoadedState());
  }*/
/* Future<void> loadSavedCredentials() async {
    rememberMe = CacheHelper.get(key: 'remember_me') ?? false;
    if (rememberMe) {
      // ✅ Only loads if "rememberMe" is true
      String? savedEmail = CacheHelper.get(key: 'email');
      String? savedPassword = CacheHelper.get(key: 'password');

      if (savedEmail != null && savedPassword != null) {
        emailController.text = savedEmail;
        passwordController.text = savedPassword;
      }
    }
    emit(CredentialsLoadedState());
  }*/
/// Handle user login
/* Future<void> login({required LoginInputModel loginInputModel}) async {
    emit(LoginLoading());

    var result = await authRepo.Login(loginInputModel: loginInputModel);

    result.fold(
      (failure) => emit(LoginFailure(errorMessage: failure.errorMessage)),
      (loginModel) async {
        await saveCredentials();
        // Save credentials if rememberMe is enabled
        emit(LoginSuccess(userTokinModel: loginModel));
      },
    );
  }*/
/*Future<ArtSchoolLoginModel> login({required ArtSchoolLoginInputModel loginInputModel}) async {
    emit(LoginLoading());

    var result = await authRepo.login(loginInputModel: loginInputModel);

    result.fold(
          (failure) => emit(LoginFailure(errorMessage: failure.errorMessage)),
          (loginModel) async {
        await saveCredentials();
        // Save credentials if rememberMe is enabled
        emit(LoginSuccess(loginModel: loginModel));
      },
    );
  }*/
import 'package:flutter_bloc/flutter_bloc.dart';
class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;
  bool _isLoggingIn = false;

  LoginCubit(this.authRepo) : super(LoginInitial());

  Future<void> login({required LoginInputModel loginInputModel}) async {
    if (_isLoggingIn) return;
    _isLoggingIn = true;

    emit(LoginLoading());

    final result = await authRepo.login(loginInputModel: loginInputModel);

    result.fold(
          (failure) {
        // Network/server error → emit failure
        emit(LoginFailure(errorMessage:failure.errorMessage));
      },
          (loginModel) {
        final token = loginModel.token;
        if (token != null && token.isNotEmpty) {
            // ✅ Only student is considered success
            emit(LoginSuccess(token: token));
          } else {
            // ❌ Role not student → emit failure
            emit(LoginFailure(errorMessage: "تم رفض الدخول:".tr()));
          }
        }

    );

    _isLoggingIn = false;
  }
}

/*class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;
  LoginCubit(this.authRepo) : super(LoginInitial());
  static LoginCubit get(context) => BlocProvider.of(context);
  final GlobalKey<FormState> loginKey = GlobalKey<FormState>();
  bool visiblePassword = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool rememberMe = false; // Remember me state
  void toggleCheckbox() async {
    rememberMe = !rememberMe;
    await CacheHelper.put(key: 'remember_me', value: rememberMe);

    if (rememberMe) {
      await CacheHelper.put(key: 'email', value: emailController.text);
      await CacheHelper.put(key: 'password', value: passwordController.text);
    } else {
      await CacheHelper.removeData(key: 'email');
      await CacheHelper.removeData(key: 'password');
    }

    emit(CheckboxReminderState());
  }
  Future<void> loadSavedCredentials() async {
    rememberMe = CacheHelper.get(key: 'remember_me') ?? false;

    if (rememberMe) {
      String? savedEmail = CacheHelper.get(key: 'email');
      String? savedPassword = CacheHelper.get(key: 'password');

      if (savedEmail != null && savedPassword != null) {
        emailController.text = savedEmail;
        passwordController.text = savedPassword;
      }
    } else {
      // ⚠️ Clear fields if rememberMe is off
      emailController.clear();
      passwordController.clear();
    }

    emit(CredentialsLoadedState());
  }
  void clearTextFields() {
    emailController.clear();
    passwordController.clear();
    visiblePassword = true;

    emit(ClearTextFieldsState()); // ✅ Notify UI
  }
  bool  _isLoggingIn = false;
  Future<void> login({required LoginInputModel loginInputModel}) async {
    if (_isLoggingIn) return; // prevent multiple taps
    _isLoggingIn = true;

    emit(LoginLoading());

    final result = await authRepo.login(loginInputModel: loginInputModel);

    result.fold(
          (failure) {
        // API/network failure
        emit(LoginFailure(errorMessage: failure.errorMessage));
      },
          (loginModel) {
        final token = loginModel.token;

        if (token != null && token.isNotEmpty) {
          final decodedToken = JwtDecoder.decode(token);
          final role = decodedToken["role"];

          if (role == "Student") {
            emit(LoginSuccess(token: token));
          } else {
            // Role is not Student → treat as failure
            emit(LoginFailure(errorMessage: "تم رفض الدخول: يمكن لطلاب الشهادات فقط الوصول إلى هذا التطبيق.".tr()));
          }
        } else {
          // Token is null/empty
          emit(LoginFailure(errorMessage: "خطا فى البريد الالكترونى او كلمه المرور".tr()));
        }
      },
    );

    _isLoggingIn = false;
  }
  /*Future<void> login({required LoginInputModel loginInputModel}) async {
    if (_isLoggingIn) return; // prevent multiple taps
    _isLoggingIn = true;

    emit(LoginLoading());

    final result = await authRepo.login(loginInputModel: loginInputModel);

    result.fold(
          (failure) {
        emit(LoginFailure(errorMessage: failure.errorMessage));
      },
          (loginModel) {
        if (loginModel.token != null && loginModel.token!.isNotEmpty) {
          emit(LoginSuccess(token: loginModel.token!));
        } else {
          emit(LoginFailure(errorMessage: "اسم المستخدم أو كلمة المرور غير صحيحة"));
        }
      },
    );

    _isLoggingIn = false;
  }*/

  /*Future<void> login({required LoginInputModel loginInputModel}) async {
    if (_isLoggingIn) return; // prevent multiple taps
    _isLoggingIn = true;
    emit(LoginLoading());

      final result = await authRepo.login(
        loginInputModel:loginInputModel
      );
      result.fold(
            (failure) => emit(LoginFailure(errorMessage: failure.errorMessage)),
            (loginModel) async {
              if (loginModel.token != null && loginModel.token!.isNotEmpty) {
                emit(LoginSuccess(token: loginModel.token!));
              } else {
                emit(LoginFailure(errorMessage: "اسم المستخدم أو كلمة المرور غير صحيحة"));
              }
          // await saveCredentials();
          // Save credentials if rememberMe is enabled
          // emit(LoginSuccess( token: loginModel.token!));
        },
      );
      // Check token
      /*if (response.token != null && response.token!.isNotEmpty) {
        emit(LoginSuccess(response.token!));
      } else {
        emit(LoginFailure("اسم المستخدم أو كلمة المرور غير صحيحة"));
      }*/
    }*/

}*/

/*class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;

  LoginCubit(this.authRepo) : super(LoginInitial());

  static LoginCubit get(context) => BlocProvider.of(context);
  final GlobalKey<FormState> loginKey = GlobalKey<FormState>();
  bool visiblePassword = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool rememberMe = false; // Remember me state
  void toggleCheckbox() async {
    rememberMe = !rememberMe;
    await CacheHelper.put(key: 'remember_me', value: rememberMe);

    if (rememberMe) {
      await CacheHelper.put(key: 'email', value: emailController.text);
      await CacheHelper.put(key: 'password', value: passwordController.text);
    } else {
      await CacheHelper.removeData(key: 'email');
      await CacheHelper.removeData(key: 'password');
    }

    emit(CheckboxReminderState());
  }
  Future<void> loadSavedCredentials() async {
    rememberMe = CacheHelper.get(key: 'remember_me') ?? false;

    if (rememberMe) {
      String? savedEmail = CacheHelper.get(key: 'email');
      String? savedPassword = CacheHelper.get(key: 'password');

      if (savedEmail != null && savedPassword != null) {
        emailController.text = savedEmail;
        passwordController.text = savedPassword;
      }
    } else {
      // ⚠️ Clear fields if rememberMe is off
      emailController.clear();
      passwordController.clear();
    }

    emit(CredentialsLoadedState());
  }
  void clearTextFields() {
    emailController.clear();
    passwordController.clear();
    visiblePassword = true;

    emit(ClearTextFieldsState()); // ✅ Notify UI
  }

  /// Save or remove credentials based on rememberMe state using CacheHelper
  Future<void> saveCredentials() async {
    if (rememberMe&& emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      /* if (rememberMe && emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
        await CacheHelper.put(key: 'email', value: emailController.text);
        await CacheHelper.put(key: 'password', value: passwordController.text);
      }*/
      await CacheHelper.put(key: 'remember_me', value: true);
      await CacheHelper.put(key: 'email', value: emailController.text);
      await CacheHelper.put(key: 'password', value: passwordController.text);

    } else {
      await CacheHelper.put(key: 'remember_me', value: false);
      await CacheHelper.removeData(key: 'email');
      await CacheHelper.removeData(key: 'password');
    }
    emit(CredentialsSavedState());
  }

  void changePasswordVisibility() {
    visiblePassword = !visiblePassword;
    emit(PasswordVisibilityState());
  }
  // reset method
  void reset() {
    visiblePassword=true;
  }
  Future<void> login({required LoginInputModel loginInputModel}) async {
    emit(LoginLoading());

    var result = await authRepo.Login(loginInputModel: loginInputModel);

    result.fold(
          (failure) => emit(LoginFailure(errorMessage: failure.errorMessage)),
          (loginModel) async {
        await saveCredentials();
        // Save credentials if rememberMe is enabled
        emit(LoginSuccess(loginModel: loginModel));
      },
    );
  }

  /*Future<LoginModel> login({
    required ArtSchoolLoginInputModel loginInputModel,
  }) async {
    emit(LoginLoading());

    var result = await authRepo.login(loginInputModel: loginInputModel);

    return result.fold(
          (failure) {
        emit(LoginFailure(errorMessage: failure.errorMessage));
        // You can return a default value here if failure occurs, or handle it differently
        throw Exception("Login failed: ${failure.errorMessage}");
      },
          (loginModel) async {
        await saveCredentials();
        emit(LoginSuccess(loginModel: loginModel));
        return loginModel; // Ensure a value is returned
      },
    );
  }*/

}*/