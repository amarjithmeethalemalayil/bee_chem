part of 'login_bloc.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class LoginLoading extends LoginState {}

final class LoginSuccess extends LoginState {
  final UserEntity user;

  LoginSuccess(this.user);
}

final class LoginFailure extends LoginState {
  final String message;

  LoginFailure(this.message);
}

final class PasswordVisibilityToggled extends LoginState {
  final bool isPasswordVisible;

  PasswordVisibilityToggled(this.isPasswordVisible);
}

class CheckboxState extends LoginState {
  final bool isChecked;
  CheckboxState(this.isChecked);
}
