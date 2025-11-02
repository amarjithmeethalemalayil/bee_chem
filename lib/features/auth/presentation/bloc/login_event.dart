part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

class LoginTapped extends LoginEvent {
  final String email;
  final String password;

  LoginTapped({required this.email, required this.password});
}

class ShowPasswordToggled extends LoginEvent {
  final bool isPasswordVisible;

  ShowPasswordToggled({required this.isPasswordVisible});
}

class CheckboxToggled extends LoginEvent {
  final bool isChecked;
  CheckboxToggled(this.isChecked);
}
