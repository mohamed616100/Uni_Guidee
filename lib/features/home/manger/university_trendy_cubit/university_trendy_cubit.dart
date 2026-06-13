import 'package:bloc_statemanagement/features/home/data/repo/university_trendy_repo.dart';
import 'package:bloc_statemanagement/features/home/manger/university_trendy_cubit/university_trendy_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../result_ofunvsearch/data/model/un_model.dart';



class UniversityTrendyCubit
    extends Cubit<UniversityTrendyState> {

  final UniversityTrendyRepo repo;

  UniversityTrendyCubit(this.repo)
      : super(UniversityInitial());

  static UniversityTrendyCubit get(context) =>
      BlocProvider.of(context);

  List<UniversityModel> universities = [];

  Future getUniversities() async {

    emit(UniversityLoading());

    final result =
    await repo.getUniversities();

    result.fold(

          (error) {

        emit(
          UniversityError(error),
        );
      },

          (data) {

        universities = data;

        emit(
          UniversitySuccess(data),
        );
      },
    );
  }
}