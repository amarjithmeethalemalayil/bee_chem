import 'package:bee_chem/core/utils/save_data.dart';
import 'package:bee_chem/features/auth/domain/entity/user_entity.dart';
import 'package:bee_chem/features/auth/domain/usecase/login_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  bool _isPasswordVisible = false;
  bool _isChecked = false;

  LoginBloc({required this.loginUseCase}) : super(LoginInitial()) {
    on<LoginTapped>(_onLoginTapped);
    on<ShowPasswordToggled>(_onShowPasswordToggled);
    on<CheckboxToggled>(_onCheckboxToggled);
  }

  Future<void> _onLoginTapped(
    LoginTapped event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    final result = await loginUseCase(event.email, event.password);
    result.fold((failure) => emit(LoginFailure(failure)), (user) {
      if (user.accessToken!.isNotEmpty) {
        if (_isChecked) {
          saveEmail(event.email);
        }
        emit(LoginSuccess(user));
      } else {
        emit(LoginFailure("There is an issue! Try Again"));
      }
    });
  }

  void _onShowPasswordToggled(
    ShowPasswordToggled event,
    Emitter<LoginState> emit,
  ) {
    _isPasswordVisible = event.isPasswordVisible;
    emit(PasswordVisibilityToggled(_isPasswordVisible));
  }

  Future<void> saveEmail(String email) async {
    await SaveData.saveString(email);
  }

  void _onCheckboxToggled(CheckboxToggled event, Emitter<LoginState> emit) {
    _isChecked = event.isChecked;
    emit(CheckboxState(_isChecked));
  }
}
