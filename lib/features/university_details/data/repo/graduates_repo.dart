import 'package:dartz/dartz.dart';
import '../../../../../core/api/api_consumer.dart';
import '../../../../../core/errors/exception.dart';
import '../model/graduate_model.dart';

class GraduatesRepo {
  final ApiConsumer api;

  GraduatesRepo(this.api);

  Future<Either<String, List<GraduateModel>>> getGraduates({
    required int universityId,
  }) async {
    try {
      final response = await api.get(
        '/api/graduates/$universityId',
      );
      final List data = response['data'];
      return right(
        data.map((e) => GraduateModel.fromJson(e)).toList(),
      );
    } on ServerException catch (e) {
      return left(e.errModel.message ?? 'حدث خطأ');
    }
  }
}