
import 'package:dartz/dartz.dart';
import '../../../../core/api/api_consumer.dart';
import '../../../../core/errors/exception.dart';
import '../model/college_model.dart';

class CollegesRepo {

  final ApiConsumer api;

  CollegesRepo(this.api);

  Future<Either<String,
      List<CollegeModel>>> getColleges({

    required int universityId,

  }) async {

    try {

      final response = await api.get(
        '/api/colleges/$universityId',

        queryParameters: {
          "per_page": 20,
        },
      );

      final List data =
      response['data'];

      return right(

        data.map(
              (e) =>
              CollegeModel.fromJson(e),
        ).toList(),
      );

    } on ServerException catch (e) {

      return left(
        e.errModel.message ??
            "حدث خطأ",
      );
    }
  }
}