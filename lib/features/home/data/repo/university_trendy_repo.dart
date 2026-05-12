import 'package:bloc_statemanagement/core/api/api_consumer.dart';
import 'package:bloc_statemanagement/core/errors/exception.dart';
import 'package:bloc_statemanagement/features/home/data/model/university_trendy_model.dart';
import 'package:dartz/dartz.dart';

class UniversityTrendyRepo {

  final ApiConsumer api;

  UniversityTrendyRepo(this.api);

  Future<Either<String,
      List<UniversityTrendyModel>>> getUniversities() async {

    try {

      final response = await api.get(
        "/api/universities/trendy",
      );

      final List<dynamic> data =
      response['data'];

      final universities = data
          .map(
            (e) => UniversityTrendyModel.fromJson(e),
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