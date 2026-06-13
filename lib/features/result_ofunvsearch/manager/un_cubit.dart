
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/un_model.dart';
import '../data/repo/un_repo.dart';

import 'un_states.dart';

class UniversitiesCubit extends Cubit<UniversitiesState> {
  final UniversitiesRepo repo;

  UniversitiesCubit(this.repo) : super(UniversitiesInitial());

  static UniversitiesCubit get(context) => BlocProvider.of(context);

  List<UniversityModel> universities = [];

  Future<void> getUniversities({String? search, String? type}) async {
    emit(UniversitiesLoading());
    final result = await repo.getUniversities(search: search, type: type);
    result.fold(
          (error) => emit(UniversitiesError(error)),
          (data) {
        universities = data;
        emit(UniversitiesSuccess(data));
      },
    );
  }
  void reset() {
    emit(UniversitiesInitial());
  }
}