import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
class CustomTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final Widget? icon;
  final Widget? prefix;
  final String? Function(String?)? validator;
  final String? forceErrorText;

  const CustomTextField({
    super.key,
    this.forceErrorText,
    required this.label,
    this.prefix,
    required this.hintText,
    required this.controller,
    this.obscureText = false,
    this.icon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.primaryDark,
          ),
        ),

        SizedBox(height: 8.h),

        TextFormField(
          forceErrorText:forceErrorText ,
          controller: controller,
          validator: validator,
          obscureText: obscureText,
          textAlign: TextAlign.right,
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 16.sp,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.ibmPlexSansArabic(
              fontSize: 16.sp,
              color: AppColors.primaryDark.withOpacity(0.3),
            ),

            filled: true,
            fillColor: Colors.white,

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: const Color(0xFF154618).withOpacity(0.1),
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: AppColors.primary,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: Colors.red,
              ),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: Colors.red,
                width: 1.5,
              ),
            ),

            errorStyle: GoogleFonts.ibmPlexSansArabic(
              fontSize: 12.sp,
              color: Colors.red,
            ),

            contentPadding: EdgeInsets.symmetric(
              vertical: 16.h,
              horizontal: 16.w,
            ),

            suffixIcon: icon,
            prefixIcon: prefix,
          ),
        ),

        SizedBox(height: 20.h),
      ],
    );
  }
}