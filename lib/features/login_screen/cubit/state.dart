abstract class LoginState {}

class InitialLoginState extends LoginState {}

class LoadingLoginState extends LoginState {}

class LoadedLoginState extends LoginState {}

class ErrorLoginState extends LoginState {
  final String? msg;
  ErrorLoginState(this.msg);
}
