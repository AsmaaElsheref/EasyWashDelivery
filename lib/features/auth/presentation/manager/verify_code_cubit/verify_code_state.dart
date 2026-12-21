
abstract class VerifyDeliveryCodeState  {}
class VerifyDeliveryCodeInitial extends VerifyDeliveryCodeState {}
class VerifyDeliveryCodeLoading extends VerifyDeliveryCodeState {}
class VerifyDeliveryCodeSuccess extends VerifyDeliveryCodeState {
  final String token;
  VerifyDeliveryCodeSuccess({required this.token});}
/* class LoginSuccess extends LoginState {
  UserTokinModel userTokinModel;
  LoginSuccess({required this.userTokinModel});}*/
class VerifyDeliveryCodeFailure extends VerifyDeliveryCodeState {
  String errorMessage;
  VerifyDeliveryCodeFailure({required this.errorMessage,});
}
/*
class PasswordVisibilityState extends VerifyState{}
class CheckboxReminderState extends VerifyState{}

class CredentialsLoadedState extends VerifyState {}

class CredentialsSavedState extends VerifyState {}
class ClearTextFieldsState extends VerifyState {} // ✅ Add this state*/