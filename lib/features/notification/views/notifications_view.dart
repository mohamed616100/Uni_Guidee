import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../manager/notification_cubit.dart';
import '../manager/notification_states.dart';
import 'widgets/notification_app_bar.dart';
import 'widgets/notification_list.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBackground,

      body: SafeArea(
        child: BlocBuilder<
            NotificationCubit,
            NotificationState>(

          builder: (context, state) {

            if (state is NotificationLoading) {

              return const Center(
                child:
                CircularProgressIndicator(),
              );
            }

            if (state is NotificationError) {

              return Center(
                child: Text(state.error),
              );
            }

            final cubit =
            NotificationCubit.get(context);

            return Column(
              children: [

                SizedBox(height: 20.h),

                const NotificationAppBar(),

                SizedBox(height: 20.h),

                Expanded(
                  child: NotificationList(
                    notifications:
                    cubit.notifications,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}