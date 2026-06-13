import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PersonalDataHeader extends StatelessWidget {
  const PersonalDataHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 45.w),
        Expanded(
          child: Center(
            child: Text(
              "تعديل البيانات",
              style: GoogleFonts.ibmPlexSansArabic(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            width: 32.w,
            height: 32.h,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward,
              color: AppColors.primaryDark,
              size: 18.sp,
            ),
          ),
        ),

      ],
    );
  }
}