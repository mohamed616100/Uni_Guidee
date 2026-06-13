import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';

class ProfileInfo extends StatelessWidget {
  const ProfileInfo({super.key, required this.name, required this.email});
  final String name;
  final String email;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          name,
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryDark,
          ),
        ),

        SizedBox(height: 4.h),

        Text(
          email,
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 14.sp,
            color: const Color(0xff8EA086),
          ),
        ),
      ],
    );
  }
}