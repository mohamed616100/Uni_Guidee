// colleges_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/college_model.dart';
import '../../data/repo/colleges_repo.dart';
import 'colleges_states.dart';

class CollegesCubit
    extends Cubit<CollegesState> {

  CollegesCubit(this.repo)
      : super(CollegesInitial());

  static CollegesCubit get(context) =>
      BlocProvider.of(context);

  final CollegesRepo repo;

  List<CollegeModel> colleges = [];

  Future<void> getColleges({

    required int universityId,

  }) async {

    emit(CollegesLoading());

    final result =
    await repo.getColleges(
      universityId: universityId,
    );

    result.fold(

          (error) {

        emit(
          CollegesError(error),
        );
      },

          (data) {

        colleges = data;

        emit(
          CollegesSuccess(data),
        );
      },
    );
  }
}