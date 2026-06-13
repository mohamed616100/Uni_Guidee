abstract class FavoriteState {}

class FavoriteInitial
    extends FavoriteState {}

class FavoriteLoading
    extends FavoriteState {

  final int universityId;

  FavoriteLoading({
    required this.universityId,
  });
}

class FavoriteUpdated
    extends FavoriteState {

  final int universityId;
  final bool isFav;

  FavoriteUpdated({
    required this.universityId,
    required this.isFav,
  });
}

class FavoriteError
    extends FavoriteState {

  final String error;
  final int universityId;

  FavoriteError({
    required this.error,
    required this.universityId,
  });
}
class UniversitiesInitial
    extends FavoriteState {}

class UniversitiesLoading
    extends FavoriteState {}

class UniversitiesSuccess
    extends FavoriteState {

  final List<dynamic> universities;

  UniversitiesSuccess(
      this.universities,
      );
}

class UniversitiesError
    extends FavoriteState {

  final String error;

  UniversitiesError(this.error);
}