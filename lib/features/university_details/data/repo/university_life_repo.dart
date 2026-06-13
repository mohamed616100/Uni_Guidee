import 'package:dartz/dartz.dart';

import '../../../../core/api/api_consumer.dart';

import '../../../../core/errors/exception.dart';

import '../model/university_life_model.dart';

class UniversityLifeRepo {

  final ApiConsumer api;

  UniversityLifeRepo(this.api);

  Future<Either<String,
      List<UniversityLifeModel>>>
  getUniversityLife({

    required int universityId,
  }) async {

    try {

      final response =
      await api.get(

        "/api/university_life/$universityId",
      );

      final List data =
      response['data'];

      final universityLife =

      data.map(

            (e) =>

            UniversityLifeModel
                .fromJson(e),

      ).toList();

      return right(
        universityLife,
      );

    } on ServerException catch (e) {

      return left(

        e.errModel.message ??

            "حدث خطأ",
      );
    }
  }
}