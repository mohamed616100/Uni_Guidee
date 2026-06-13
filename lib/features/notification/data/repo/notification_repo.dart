import 'package:dartz/dartz.dart';
import '../../../../core/api/api_consumer.dart';
import '../../../../core/errors/exception.dart';
import '../model/notification_model.dart';
class NotificationRepo {
  final ApiConsumer api;
  NotificationRepo(this.api);
  Future<Either<String,
      List<NotificationModel>>>
  getNotifications() async {

    try {

      final response =
      await api.get(
        "/api/notifications",
      );

      final List data =
      response['data'];

      final notifications =
      data.map(
            (e) =>
            NotificationModel
                .fromJson(e),
      ).toList();

      return right(
        notifications,
      );

    } on ServerException catch (e) {

      return left(

        e.errModel.message ??

            "حدث خطأ أثناء جلب الإشعارات",
      );
    }
  }

  Future<Either<String, String>>
  markAsRead({
    required int notificationId,
  }) async {

    try {

      await api.patch(

        "/api/notifications/mark-as-read/$notificationId",
      );

      return right(
        "success",
      );

    } on ServerException catch (e) {

      return left(

        e.errModel.message ??

            "حدث خطأ",
      );
    }
  }
}