import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/model/notification_model.dart';
import '../../manager/notification_cubit.dart';
import '../../manager/notification_states.dart';

class NotificationItem
    extends StatelessWidget {

  const NotificationItem({
    super.key,
    required this.item,
  });

  final NotificationModel item;

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<
        NotificationCubit,
        NotificationState>(

      builder: (context, state) {

        final isLoading =

            state is MarkNotificationLoading &&

                state.notificationId ==
                    item.id;

        final isRead =
            item.readStatus == "true";

        return GestureDetector(

          onTap: () {

            if (!isRead) {

              NotificationCubit
                  .get(context)
                  .markAsRead(

                notificationId:
                item.id,
              );
            }
          },

          child: Container(

            padding: EdgeInsets.all(18.w),

            decoration: BoxDecoration(

              color: isRead
                  ? Colors.white
                  : const Color(0xffF2FBEA),

              borderRadius:
              BorderRadius.circular(24.r),

              border: Border.all(
                color:
                const Color(0xffE7E7E7),
              ),
            ),

            child: Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Container(
                  width: 56.w,
                  height: 56.h,

                  decoration:
                  const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),

                  child: isLoading

                      ? Padding(
                    padding:
                    EdgeInsets.all(14.w),

                    child:
                    CircularProgressIndicator(
                      strokeWidth: 2,
                      color:
                      AppColors.primaryDark,
                    ),
                  )

                      : Icon(

                    isRead
                        ? Icons.notifications_none
                        : Icons.notifications_active,

                    color:
                    AppColors.primaryDark,
                  ),
                ),

                SizedBox(width: 14.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.end,

                    children: [

                      Text(
                        item.title,

                        textAlign:
                        TextAlign.right,

                        style:
                        GoogleFonts.ibmPlexSansArabic(

                          fontSize: 18.sp,

                          fontWeight:
                          FontWeight.bold,

                          color:
                          AppColors.primaryDark,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        item.message,

                        textAlign:
                        TextAlign.right,

                        style:
                        GoogleFonts.ibmPlexSansArabic(

                          fontSize: 14.sp,

                          height: 1.8,

                          color:
                          AppColors.primaryDark
                              .withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}