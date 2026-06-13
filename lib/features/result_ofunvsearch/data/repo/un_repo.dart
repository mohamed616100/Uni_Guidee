import 'package:dartz/dartz.dart';
import 'package:bloc_statemanagement/core/api/api_consumer.dart';
import 'package:bloc_statemanagement/core/errors/exception.dart';
import '../model/un_model.dart';
class UniversitiesRepo {
  final ApiConsumer api;

  UniversitiesRepo(this.api);

  Future<Either<String, List<UniversityModel>>> getUniversities({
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
        '/api/universities',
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