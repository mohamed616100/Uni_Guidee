import 'package:dartz/dartz.dart';

import '../../../../../core/api/api_consumer.dart';
import '../../../../core/api/api_key.dart';
import '../../../../core/errors/exception.dart';
import '../model/user_model.dart';


class HomeRepo {
  final ApiConsumer api;

  HomeRepo(this.api);

  Future<Either<String, GetUserModel>> getUser() async {
    try {
      final response = await api.get(
        EndPoint.getUser,
      );
      return right(GetUserModel.fromJson(response));
    } on ServerException catch (e) {
      return left(
        e.errModel.message ?? "حدث خطأ أثناء جلب البيانات",
      );
    }
  }
}