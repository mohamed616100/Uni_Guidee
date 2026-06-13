import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/graduate_model.dart';
import '../../data/repo/graduates_repo.dart';
import 'graduates_states.dart';

class GraduatesCubit extends Cubit<GraduatesState> {
  final GraduatesRepo repo;

  GraduatesCubit(this.repo) : super(GraduatesInitial());

  static GraduatesCubit get(context) => BlocProvider.of(context);

  List<GraduateModel> graduates = [];

  Future<void> getGraduates({required int universityId}) async {
    emit(GraduatesLoading());
    final result = await repo.getGraduates(universityId: universityId);
    result.fold(
          (error) => emit(GraduatesError(error)),
          (data) {
        graduates = data;
        emit(GraduatesSuccess(data));
      },
    );
  }
}