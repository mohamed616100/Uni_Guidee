import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    this.iconBg,
    this.iconColor,
  });

  final IconData icon;
  final String title;
  final Color? iconBg;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(26.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.grey.shade400,
            size: 16.sp,
          ),

          const Spacer(),

          Text(
            title,
            style: GoogleFonts.ibmPlexSansArabic(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),

          SizedBox(width: 14.w),

          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: iconBg ?? const Color(0xffF6F7F8),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              icon,
              color: iconColor ?? AppColors.primaryDark,
              size: 20.sp,
            ),
          ),
        ],
      ),
    );
  }
}