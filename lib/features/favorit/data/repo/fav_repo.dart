import 'package:dartz/dartz.dart';

import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/api_key.dart';
import '../../../../core/errors/exception.dart';
import '../../../result_ofunvsearch/data/model/un_model.dart';


class FavoriteRepo {
  final ApiConsumer api;

  FavoriteRepo(this.api);

  Future<Either<String, String>> addToFav({
    required int universityId,
  }) async {
    try {

      await api.post(
        EndPoint.favAdd,
        data: {
          "university_id": universityId,
        },
      );

      return right("added");

    } on ServerException catch (e) {

      return left(
        e.errModel.message ?? "حدث خطأ",
      );
    }
  }

  Future<Either<String, String>> removeFromFav({
    required int universityId,
  }) async {
    try {

      await api.post(
        EndPoint.favRemove,
        data: {
          "university_id": universityId,
        },
      );

      return right("removed");

    } on ServerException catch (e) {

      return left(
        e.errModel.message ?? "حدث خطأ",
      );
    }
  }


  Future<Either<String, List<UniversityModel>>> getFavUniversities({
    String? search,
    String? type,
  }) async {
    try {
      final Map<String, dynamic> params = {
        'per_page': 50,
      };

      if (search != null && search.isNotEmpty) {
        params['search'] = search;
      }

      if (type != null && type.isNotEmpty) {
        params['type'] = type;
      }

      final response = await api.get(
        '/api/university_fav',
        queryParameters: params,
      );

      final List data = response['data'];

      return right(
        data.map((e) => UniversityModel.fromJson(e)).toList(),
      );
    } on ServerException catch (e) {
      return left(
        e.errModel.message ?? 'حدث خطأ أثناء جلب البيانات',
      );
    }
  }
}