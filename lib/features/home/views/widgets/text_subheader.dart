import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
class TextSubheader extends StatelessWidget {
  const TextSubheader({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "دور علي ",
                style: GoogleFonts.ibmPlexSansArabic(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),

              TextSpan(
                text: "مستقبلك",
                style: GoogleFonts.ibmPlexSansArabic(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 8.h),


        Text(
          "اكتشف كل الجامعات المصرية بسهولة",
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 14.sp,
            color: AppColors.onSubTextTab,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
