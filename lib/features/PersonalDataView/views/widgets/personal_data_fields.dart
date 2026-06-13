import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PersonalDataFields extends StatelessWidget {
  const PersonalDataFields({
    super.key,
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _title("الاسم بالكامل"),
        SizedBox(height: 10.h),
        _field(value: name, icon: Icons.person_outline),
        SizedBox(height: 24.h),
        _title("البريد الإلكتروني"),
        SizedBox(height: 10.h),
        _field(value: email, icon: Icons.mail_outline),
      ],
    );
  }

  Widget _title(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        title,
        style: GoogleFonts.ibmPlexSansArabic(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.primaryDark,
        ),
      ),
    );
  }

  Widget _field({required String value, required IconData icon}) {
    return Container(
      height: 58.h,
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xffE7E7E7)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const Spacer(),
          Text(
            value,
            style: GoogleFonts.ibmPlexSansArabic(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}