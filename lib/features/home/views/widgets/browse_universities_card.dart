import 'package:bloc_statemanagement/core/functions/custom_navigation.dart';
import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../result_ofunvsearch/views/result_ofunvsearch_view.dart';
class BrowseUniversitiesCard extends StatelessWidget {
  const BrowseUniversitiesCard({super.key});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        customPush(context, ResultOfunvsearchView());
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 12.h,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: const Color(0xffAFEC70).withOpacity(0.40),
          ),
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Container(
                        width: 24.w,
                        height: 24.h,
                        decoration:  BoxDecoration(
                          color: Color(0xffAFEC70),
                          border: Border.all(
                            color: AppColors.primaryDark,
                            width: 2.w,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.explore_sharp,
                          color: AppColors.primaryDark,
                          size: 12.sp,
                        ),
                      ),

                      SizedBox(width: 16.w),

                      Text(
                        "تصفح الجامعات",
                        style: GoogleFonts.ibmPlexSansArabic(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Padding(
                    padding: EdgeInsets.only(right: 42.w),
                    child: Text(
                      "تصفح الجامعات المصرية سواء كانت خاصة حكومية او معاهد عليا",
                      style: GoogleFonts.ibmPlexSansArabic(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.onSubTextTab,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 12.w),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.onSubTextTab,
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }
}