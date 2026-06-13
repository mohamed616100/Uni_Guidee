

import '../../data/model/college_model.dart';

abstract class CollegesState {}

class CollegesInitial
    extends CollegesState {}

class CollegesLoading
    extends CollegesState {}

class CollegesSuccess
    extends CollegesState {

  final List<CollegeModel> colleges;

  CollegesSuccess(this.colleges);
}

class CollegesError
    extends CollegesState {

  final String error;

  CollegesError(this.error);
}