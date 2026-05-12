import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';

class TrendingUniversityCard extends StatelessWidget {
  const TrendingUniversityCard({
    super.key,
    required this.title,
    required this.rate,
    this.image,
  });

  final String title;
  final String rate;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200.w,
      padding:EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xffF3F4F6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          // Logo container
          Container(
            width: 48.w,
            height: 48.h,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xffF5F8EC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image ?? "",
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.school,
                  color: AppColors.primaryDark,
                  size: 22,
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  style: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
               SizedBox(height: 6.h),
                Container(
                  padding:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: const Color(0xff4E7F45),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    "${
                        '+15% اهتمام'
                    }",
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}