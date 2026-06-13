import 'package:bloc_statemanagement/core/functions/custom_navigation.dart';
import 'package:bloc_statemanagement/features/notification/views/notifications_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../notification/manager/notification_cubit.dart';
import '../../../notification/manager/notification_states.dart';
import '../../manger/user_cubit/user_cubit.dart';
import '../../manger/user_cubit/user_states.dart';
class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Stack(
              children: [
                BlocBuilder<UserCubit, UserState>(
                  builder: (context, state) {

                    String firstLetter = "U";

                    if (state is UserSuccess) {

                      firstLetter =
                          state.model.user.name
                              .trim()
                              .characters
                              .first
                              .toUpperCase();
                    }

                    return Container(

                      width: 40.w,
                      height: 40.h,

                      decoration: BoxDecoration(

                        shape: BoxShape.circle,

                        gradient: const LinearGradient(

                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,

                          colors: [
                            Color(0xff2D6B25),
                            Color(0xffAFEC70),
                          ],
                        ),

                        boxShadow: [

                          BoxShadow(
                            color: const Color(0xff2D6B25)
                                .withOpacity(0.25),

                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Center(

                        child: Text(

                          firstLetter,

                          style:
                          GoogleFonts.ibmPlexSansArabic(

                            fontSize: 18.sp,

                            fontWeight:
                            FontWeight.bold,

                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 10.w,
                    height: 10.h,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white, width: 2.w),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(width: 12.w),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "اهلا بيك يا 👋 ",
                  style: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 14.sp,
                    color: AppColors.onSubTextTab,
                  ),
                ),
                SizedBox(height: 4.h),
                BlocBuilder<UserCubit, UserState>(
                  builder: (context, state) {
                    if (state is UserSuccess) {
                      return Text(
                        state.model.user.name,
                        style: GoogleFonts.ibmPlexSansArabic(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      );
                    }
                    if (state is UserError) {
                      return Text(
                          state.error,
                          style: GoogleFonts.ibmPlexSansArabic(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ));
                    }
                    if (state is UserLoading) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              width: 120.w,
                              height: 14.h,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              width: 80.w,
                              height: 18.h,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return const Text("");
                    }
                  },
                ),
              ],
            ),
          ],
        ),
        BlocBuilder<
            NotificationCubit,
            NotificationState>(

          builder: (context, state) {

            final cubit =
            NotificationCubit.get(context);

            final hasUnread =

            cubit.notifications.any(

                  (e) =>

              e.readStatus == "false" ||

                  e.isRead == 0,
            );

            return InkWell(

              onTap: () {

                customPush(
                  context,
                  const NotificationsView(),
                );
              },

              child: Container(

                width: 50.w,
                height: 50.w,

                decoration: BoxDecoration(

                  shape: BoxShape.circle,

                  border: Border.all(
                    color:
                    const Color(0xffF3F4F6),
                  ),
                ),

                child: Stack(

                  children: [

                    Center(

                      child: Icon(

                        Icons.notifications_none,

                        color:
                        AppColors.primaryDark,

                        size: 26.sp,
                      ),
                    ),

                    if (hasUnread)

                      Positioned(

                        right: 10.w,
                        top: 10.h,

                        child: Container(

                          width: 10.w,
                          height: 10.h,

                          decoration:
                          const BoxDecoration(

                            color: Colors.red,

                            shape:
                            BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        )
      ],
    );
  }
}
