import '../../data/model/university_trendy_model.dart';

abstract class UniversityTrendyState {}

class UniversityInitial
    extends UniversityTrendyState {}

class UniversityLoading
    extends UniversityTrendyState {}

class UniversitySuccess
    extends UniversityTrendyState {

  final List<UniversityTrendyModel>
  universities;

  UniversitySuccess(
      this.universities,
      );
}

class UniversityError
    extends UniversityTrendyState {

  final String error;

  UniversityError(this.error);
}