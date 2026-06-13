
import '../data/model/un_model.dart';

abstract class UniversitiesState {}

class UniversitiesInitial extends UniversitiesState {}

class UniversitiesLoading extends UniversitiesState {}

class UniversitiesSuccess extends UniversitiesState {
  final List<UniversityModel> universities;
  UniversitiesSuccess(this.universities);
}

class UniversitiesError extends UniversitiesState {
  final String error;
  UniversitiesError(this.error);
}