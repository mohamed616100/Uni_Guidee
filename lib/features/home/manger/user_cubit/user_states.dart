
import '../../data/model/user_model.dart';

abstract class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserSuccess extends UserState {
  final GetUserModel model;

  UserSuccess(this.model);
}

class UserError extends UserState {
  final String error;

  UserError(this.error);
}