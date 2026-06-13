import 'package:bloc_statemanagement/features/Auth/Login/data/model/login_model.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginModel model;

  LoginSuccess(this.model);
}

class LoginError extends LoginState {
  final String error;

  LoginError(this.error);
}

class LoginChangePasswordVisibility extends LoginState {}