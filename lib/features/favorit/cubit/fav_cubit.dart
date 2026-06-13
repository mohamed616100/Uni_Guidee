import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/fav_repo.dart';
import 'fav_states.dart';

class FavoriteCubit extends Cubit<FavoriteState> {

  FavoriteCubit(this.repo)
      : super(FavoriteInitial());

  static FavoriteCubit get(context) =>
      BlocProvider.of(context);

  final FavoriteRepo repo;

  final Map<int, bool> favorites = {};

  List universities = [];

  bool isFavorite(int id) {
    return favorites[id] ?? false;
  }

  void setInitialFavorites({
    required int id,
    required bool isFav,
  }) {

    if (!favorites.containsKey(id)) {
      favorites[id] = isFav;
    }
  }

  Future<void> toggleFavorite(
      int id,
      ) async {

    final current =
        favorites[id] ?? false;

    favorites[id] = !current;

    emit(
      FavoriteLoading(
        universityId: id,
      ),
    );

    final result = current

        ? await repo.removeFromFav(
      universityId: id,
    )

        : await repo.addToFav(
      universityId: id,
    );

    result.fold(

          (error) {

        favorites[id] = current;

        emit(
          FavoriteError(
            error: error,
            universityId: id,
          ),
        );
      },

          (_) {

        emit(
          FavoriteUpdated(
            universityId: id,
            isFav: !current,
          ),
        );
      },
    );
  }

  Future<void> getFavUniversities({
    String? search,
    String? type,
  }) async {

    emit(UniversitiesLoading());

    final result =
    await repo.getFavUniversities(
      search: search,
      type: type,
    );

    result.fold(

          (error) {

        emit(
          UniversitiesError(error),
        );
      },

          (data) {

        universities = data;

        emit(
          UniversitiesSuccess(data),
        );
      },
    );
  }

  void reset() {
    emit(UniversitiesInitial());
  }
}