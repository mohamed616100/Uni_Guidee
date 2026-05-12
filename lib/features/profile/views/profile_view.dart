import 'package:bloc_statemanagement/features/Auth/Login/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/functions/custom_navigation.dart';
import '../../../../core/helper/cache/cache_helper.dart';
import '../../../../core/api/api_key.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.primaryDark,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 3,
                ),
                onPressed: () {
                  CacheHelper().removeData(key: ApiKeys.token);
                  CacheHelper().removeData(key: ApiKeys.isLogged);
                  CacheHelper().removeData(key: ApiKeys.userId);


                  customPushReplacement(context, const LoginView());
                },
                child: Text(
                  "تسجيل الخروج",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}