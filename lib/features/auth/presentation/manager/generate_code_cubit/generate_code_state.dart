/* class LoginSuccess extends LoginState {
  UserTokinModel userTokinModel;
  LoginSuccess({required this.userTokinModel});}*/
abstract class GenerateCodeState  {}
class GenerateCodeInitial extends GenerateCodeState {}
class GenerateCodeLoading extends GenerateCodeState {}
class GenerateCodeSuccess extends GenerateCodeState {
  final String code;
  GenerateCodeSuccess({required this.code});
}
class GenerateCodeFailure extends GenerateCodeState {
  String errorMessage;
  GenerateCodeFailure({required this.errorMessage,});
}
