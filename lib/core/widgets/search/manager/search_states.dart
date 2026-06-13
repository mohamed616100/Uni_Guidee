import '../../../../features/result_ofunvsearch/data/model/un_model.dart';

abstract class SearchState {}

class SearchInitial
    extends SearchState {}

class SearchLoading
    extends SearchState {}

class SearchSuccess
    extends SearchState {

  final List<UniversityModel> results;

  SearchSuccess(this.results);
}

class SearchError
    extends SearchState {

  final String error;

  SearchError(this.error);
}