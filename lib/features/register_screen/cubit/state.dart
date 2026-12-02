abstract class RegisterState {}

class InitialRegisterState extends RegisterState {}

class RegisterLoadingState extends RegisterState {}

class RegisterLoadedState extends RegisterState {
  final String? msg;
  RegisterLoadedState(this.msg);
}

class RegisterErrorState extends RegisterState {
  final String? msg;
  RegisterErrorState(this.msg);
}
