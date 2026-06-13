import '../../data/model/graduate_model.dart';

abstract class GraduatesState {}

class GraduatesInitial extends GraduatesState {}

class GraduatesLoading extends GraduatesState {}

class GraduatesSuccess extends GraduatesState {
  final List<GraduateModel> graduates;
  GraduatesSuccess(this.graduates);
}

class GraduatesError extends GraduatesState {
  final String error;
  GraduatesError(this.error);
}