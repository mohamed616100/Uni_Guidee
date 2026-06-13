import '../../data/model/university_life_model.dart';

abstract class UniversityLifeState {}

class UniversityLifeInitial
    extends UniversityLifeState {}

class UniversityLifeLoading
    extends UniversityLifeState {}

class UniversityLifeSuccess
    extends UniversityLifeState {

  final List<UniversityLifeModel>
  universityLife;

  UniversityLifeSuccess(
      this.universityLife,
      );
}

class UniversityLifeError
    extends UniversityLifeState {

  final String error;

  UniversityLifeError(this.error);
}