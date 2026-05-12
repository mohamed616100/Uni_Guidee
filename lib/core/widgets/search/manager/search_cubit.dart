import 'package:bloc_statemanagement/core/helper/cache/cache_helper.dart';
import 'package:bloc_statemanagement/core/widgets/search/data/repo/search_repo.dart';
import 'package:bloc_statemanagement/core/widgets/search/manager/search_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../api/api_key.dart';

class SearchCubit extends Cubit<SearchState> {

  SearchCubit(this.repo)
      : super(SearchInitial());

  final SearchRepo repo;

  final String searchHistoryKey =
      ApiKeys.searchHistory;

  Future<void> search(
      String name,
      ) async {

    try {

      emit(SearchLoading());

      await saveSearch(name);

      final result =
      await repo.search(name);

      emit(
        SearchSuccess(result),
      );

    } catch (e) {

      emit(
        SearchError(
          e.toString(),
        ),
      );
    }
  }

  Future<void> saveSearch(
      String value,
      ) async {

    if (value.trim().isEmpty) {
      return;
    }

    List<String> history =

        CacheHelper()
            .getStringList(
          key:
          searchHistoryKey,
        ) ??
            [];

    history.remove(value);

    history.insert(0, value);

    if (history.length > 10) {

      history =
          history.take(10).toList();
    }

    await CacheHelper()
        .saveStringList(

      key:
      searchHistoryKey,

      value: history,
    );
  }

  List<String> getHistory() {

    return CacheHelper()
        .getStringList(
      key:
      searchHistoryKey,
    ) ??
        [];
  }

  Future<void> removeHistoryItem(
      String value,
      ) async {

    List<String> history =

    getHistory();

    history.remove(value);

    await CacheHelper()
        .saveStringList(

      key:
      searchHistoryKey,

      value: history,
    );

    emit(SearchInitial());
  }

  Future<void> clearHistory()
  async {

    await CacheHelper()
        .removeData(
      key:
      searchHistoryKey,
    );

    emit(SearchInitial());
  }
  Future<void> searchOnly(String name) async {
    try {
      emit(SearchLoading());
      final result = await repo.search(name);
      emit(SearchSuccess(result));
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }
  void resetSearch() {
    emit(SearchInitial());
  }
}