import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/model/notification_model.dart';
import 'notification_item.dart';

class NotificationList
    extends StatelessWidget {

  const NotificationList({
    super.key,
    required this.notifications,
  });

  final List<NotificationModel>
  notifications;

  @override
  Widget build(BuildContext context) {

    if (notifications.isEmpty) {

      return const Center(
        child: Text(
          "لا يوجد إشعارات",
        ),
      );
    }

    return ListView.separated(

      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        bottom: 30.h,
      ),

      itemBuilder: (context, index) {

        return NotificationItem(
          item: notifications[index],
        );
      },

      separatorBuilder: (_, __) =>
          SizedBox(height: 16.h),

      itemCount:
      notifications.length,
    );
  }
}