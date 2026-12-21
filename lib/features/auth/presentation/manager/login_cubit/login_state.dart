
abstract class LoginState  {}
class LoginInitial extends LoginState {}
class LoginLoading extends LoginState {}
class LoginSuccess extends LoginState {
  final String token;
  LoginSuccess({required this.token});}
/* class LoginSuccess extends LoginState {
  UserTokinModel userTokinModel;
  LoginSuccess({required this.userTokinModel});}*/
class LoginFailure extends LoginState {
  String errorMessage;
  LoginFailure({required this.errorMessage,});
}

class PasswordVisibilityState extends LoginState{}
class CheckboxReminderState extends LoginState{}

class CredentialsLoadedState extends LoginState {}

class CredentialsSavedState extends LoginState {}
class ClearTextFieldsState extends LoginState {} // ✅ Add this state