import 'package:bloc_statemanagement/features/password/cubit/pass_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/pass_repo.dart';

class PassCubit extends Cubit<PassState> {
  final PassRepo repo;
  PassCubit(this.repo) : super(PassInitial());
  static PassCubit get(context) => BlocProvider.of(context);
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  bool isPasswordVisible = true;
  bool isConfirmPasswordVisible = true;
  final formKey = GlobalKey<FormState>();
  Future onPassword() async {
    if (!formKey.currentState!.validate()) return;
    emit(PassLoading());
    final result = await repo.password(
      password: passwordController.text,
      confirmPassword: confirmController.text,
    );
    result.fold(
          (error) => emit(PassError(error)),
          (message) => emit(PassSuccess(message)),
    );
  }
  void changePassVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(Chanagepassvisiabilty());
  }
  void changeConfirmPassVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    emit(ChanageConfirmpassvisiabilty());
  }
}