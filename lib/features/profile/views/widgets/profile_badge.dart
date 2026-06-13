import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileBadge extends StatelessWidget {
  const ProfileBadge({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 6.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xffEEF8DE),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xffB8F16C),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.school_outlined,
            color: AppColors.primaryDark,
            size: 16.sp,
          ),
          SizedBox(width: 8.w),
          Text(
            title,
            style: GoogleFonts.ibmPlexSansArabic(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}