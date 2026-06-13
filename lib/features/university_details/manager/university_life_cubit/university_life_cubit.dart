import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/university_life_model.dart';
import '../../data/repo/university_life_repo.dart';
import 'university_life_states.dart';

class UniversityLifeCubit
    extends Cubit<UniversityLifeState> {

  UniversityLifeCubit(this.repo)
      : super(
      UniversityLifeInitial());

  static UniversityLifeCubit
  get(context) =>

      BlocProvider.of(context);

  final UniversityLifeRepo repo;

  List<UniversityLifeModel>
  universityLife = [];

  Future<void>
  getUniversityLife({

    required int universityId,
  }) async {

    emit(
      UniversityLifeLoading(),
    );

    final result =

    await repo.getUniversityLife(

      universityId:
      universityId,
    );

    result.fold(

          (error) {

        emit(
          UniversityLifeError(error),
        );
      },

          (data) {

        universityLife = data;

        emit(
          UniversityLifeSuccess(data),
        );
      },
    );
  }
}