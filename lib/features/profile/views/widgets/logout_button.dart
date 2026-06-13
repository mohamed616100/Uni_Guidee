import 'package:bloc_statemanagement/core/api/api_key.dart';
import 'package:bloc_statemanagement/core/functions/custom_navigation.dart';
import 'package:bloc_statemanagement/core/helper/cache/cache_helper.dart';
import 'package:bloc_statemanagement/features/Auth/Login/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24.r),
      onTap: () {
        CacheHelper().removeData(key: ApiKeys.token);
        CacheHelper().removeData(key: ApiKeys.isLogged);
        CacheHelper().removeData(key: ApiKeys.userId);

        customPushReplacement(
          context,
          const LoginView(),
        );
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 22.h),
        decoration: BoxDecoration(
          color: const Color(0xffFFF1F1),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.logout_rounded,
              color: Colors.red,
              size: 16.sp,
            ),

            SizedBox(width: 10.w),

            Text(
              "تسجيل الخروج",
              style: GoogleFonts.ibmPlexSansArabic(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}