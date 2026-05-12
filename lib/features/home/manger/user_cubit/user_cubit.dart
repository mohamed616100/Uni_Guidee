import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/home_repo.dart';
import 'user_states.dart';

class UserCubit extends Cubit<UserState> {
  final HomeRepo repo;

  UserCubit(this.repo) : super(UserInitial());

  static UserCubit get(context) => BlocProvider.of(context);

  Future<void> getUser() async {
    emit(UserLoading());

    final result = await repo.getUser();

    result.fold(
          (error) => emit(UserError(error)),
          (model) => emit(UserSuccess(model)),
    );
  }
}