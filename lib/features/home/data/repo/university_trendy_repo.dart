import 'package:bloc_statemanagement/core/api/api_consumer.dart';
import 'package:bloc_statemanagement/core/errors/exception.dart';
import 'package:dartz/dartz.dart';
import '../../../result_ofunvsearch/data/model/un_model.dart';

class UniversityTrendyRepo {

  final ApiConsumer api;

  UniversityTrendyRepo(this.api);

  Future<Either<String,
      List<UniversityModel>>> getUniversities() async {

    try {

      final response = await api.get(
        "/api/universities/trendy",
      );

      final List<dynamic> data =
      response['data'];

      final universities = data
          .map(
            (e) => UniversityModel.fromJson(e),
      )
          .toList();

      return right(universities);

    } on ServerException catch (e) {

      return left(
        e.errModel.message ??
            "حدث خطأ",
      );
    }
  }
}