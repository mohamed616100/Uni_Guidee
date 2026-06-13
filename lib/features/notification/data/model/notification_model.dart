class NotificationModel {

  final int id;

  final int userId;

  final String title;

  final String message;

  final int isRead;

  final String createdAt;

  final String readStatus;

  NotificationModel({

    required this.id,

    required this.userId,

    required this.title,

    required this.message,

    required this.isRead,

    required this.createdAt,

    required this.readStatus,
  });

  factory NotificationModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return NotificationModel(

      id: json['id'] ?? 0,

      userId: json['user_id'] ?? 0,

      title: json['title'] ?? '',

      message: json['message'] ?? '',

      isRead: json['is_read'] ?? 0,

      createdAt:
      json['created_at'] ?? '',

      readStatus:
      json['read_status'] ?? 'false',
    );
  }
}