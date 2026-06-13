import 'package:bloc_statemanagement/core/errors/error_model.dart';
import 'package:dio/dio.dart';

class ServerException implements Exception {
  final ErrorModel errModel;

  ServerException({required this.errModel});
}

void handleDioExceptions(DioException e) {
  final data = e.response?.data;

  if (data != null) {

    if (data is Map<String, dynamic>) {
      throw ServerException(
        errModel: ErrorModel.fromJson(data),
      );
    }

    else if (data is String) {
      throw ServerException(
        errModel: ErrorModel(
          message: data,
        ),
      );
    }

    else {
      throw ServerException(
        errModel: ErrorModel(
          message: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  else {
    throw ServerException(
      errModel: ErrorModel(
        message: e.message ?? "Network error",
      ),
    );
  }
}