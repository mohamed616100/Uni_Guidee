import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/model/notification_model.dart';

import '../data/repo/notification_repo.dart';

import 'notification_states.dart';

class NotificationCubit
    extends Cubit<NotificationState> {

  NotificationCubit(this.repo)
      : super(NotificationInitial());

  static NotificationCubit get(
      context,
      ) =>
      BlocProvider.of(context);

  final NotificationRepo repo;

  List<NotificationModel>
  notifications = [];

  Future<void>
  getNotifications() async {

    emit(NotificationLoading());

    final result =
    await repo.getNotifications();

    result.fold(

          (error) {

        emit(
          NotificationError(error),
        );
      },

          (data) {

        notifications = data;

        emit(
          NotificationSuccess(data),
        );
      },
    );
  }

  Future<void> markAsRead({
    required int notificationId,
  }) async {

    emit(
      MarkNotificationLoading(
        notificationId:
        notificationId,
      ),
    );

    final result =
    await repo.markAsRead(
      notificationId:
      notificationId,
    );

    result.fold(

          (error) {

        emit(
          MarkNotificationError(

            error: error,

            notificationId:
            notificationId,
          ),
        );
      },

          (_) {

        final index =
        notifications.indexWhere(

              (e) =>
          e.id ==
              notificationId,
        );

        if (index != -1) {

          final old =
          notifications[index];

          notifications[index] =
              NotificationModel(

                id: old.id,

                userId: old.userId,

                title: old.title,

                message: old.message,

                isRead: 1,

                createdAt:
                old.createdAt,

                readStatus:
                "true",
              );
        }

        emit(
          MarkNotificationSuccess(
            notificationId:
            notificationId,
          ),
        );

        emit(
          NotificationSuccess(
            notifications,
          ),
        );
      },
    );
  }
}