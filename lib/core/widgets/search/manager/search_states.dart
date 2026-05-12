import '../data/model/search_model.dart';

abstract class SearchState {}

class SearchInitial
    extends SearchState {}

class SearchLoading
    extends SearchState {}

class SearchSuccess
    extends SearchState {

  final List<SearchModel> results;

  SearchSuccess(this.results);
}

class SearchError
    extends SearchState {

  final String error;

  SearchError(this.error);
}