import '../data/model/notification_model.dart';

abstract class NotificationState {}

class NotificationInitial
    extends NotificationState {}

class NotificationLoading
    extends NotificationState {}

class NotificationSuccess
    extends NotificationState {

  final List<NotificationModel>
  notifications;

  NotificationSuccess(
      this.notifications,
      );
}

class NotificationError
    extends NotificationState {

  final String error;

  NotificationError(this.error);
}

class MarkNotificationLoading
    extends NotificationState {

  final int notificationId;

  MarkNotificationLoading({
    required this.notificationId,
  });
}

class MarkNotificationSuccess
    extends NotificationState {

  final int notificationId;

  MarkNotificationSuccess({
    required this.notificationId,
  });
}

class MarkNotificationError
    extends NotificationState {

  final String error;

  final int notificationId;

  MarkNotificationError({

    required this.error,

    required this.notificationId,
  });
}