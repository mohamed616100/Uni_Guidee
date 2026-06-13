import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/model/college_model.dart';
import '../../../../core/theme/app_colors.dart';

class CollegeCard extends StatelessWidget {
  const CollegeCard({
    super.key,
    required this.collegeModel,
    required this.icon,
    required this.isExpanded,
    required this.onTap,
  });

  final CollegeModel collegeModel;
  final IconData icon;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16.r),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 16.h,
              ),
              child: Row(
                children: [
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.primaryDark,
                    size: 24.sp,
                  ),
                  const Spacer(),
                  Text(
                    collegeModel.name,
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Container(
                    width: 36.w,
                    height: 36.h,
                    decoration: BoxDecoration(
                      color: const Color(0xffEEF5E3),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(icon, color: AppColors.primaryDark, size: 20.sp),
                  ),
                ],
              ),
            ),
          ),

          if (!isExpanded)
            Padding(
              padding: EdgeInsets.only(
                right: 16.w,
                left: 16.w,
                bottom: 12.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "مصاريف تبدأ من ${collegeModel.yearlyExpenses.toString()} EGP",
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 13.sp,
                      color: AppColors.onSubTextTab,
                    ),
                  ),
                ],
              ),
            ),

          if (isExpanded) ...[
            Container(
              margin: EdgeInsets.symmetric(horizontal: 12.w),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: const Color(0xffEEF5E3),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "الحد الأدنى",
                              style: GoogleFonts.ibmPlexSansArabic(
                                fontSize: 11.sp,
                                color: AppColors.onSubTextTab,
                              ),
                            ),
                            Text(
                              "${collegeModel.minPercentage}%",
                              style: GoogleFonts.ibmPlexSansArabic(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "المصاريف السنوية",
                            style: GoogleFonts.ibmPlexSansArabic(
                              fontSize: 13.sp,
                              color: AppColors.onSubTextTab,
                            ),
                          ),
                          Text(
                            "${collegeModel.yearlyExpenses.toString().replaceAllMapped(
                              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                  (m) => '${m[1]},',
                            )} EGP",
                            style: GoogleFonts.ibmPlexSansArabic(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 16.h),

                  Text(
                    "متطلبات القبول:",
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  ...collegeModel.admissionRequirements.map(
                        (req) => Padding(
                      padding: EdgeInsets.only(bottom: 6.h),
                      child: Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: AppColors.primaryDark,
                            size: 18.sp,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              req.toString(),
                              textDirection: TextDirection.rtl,
                              style: GoogleFonts.ibmPlexSansArabic(
                                fontSize: 13.sp,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 12.h),

                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        Text(
                          "مزيد من التفاصيل",
                          style: GoogleFonts.ibmPlexSansArabic(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryDark,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.arrow_back,
                          color: AppColors.primaryDark,
                          size: 16.sp,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
          ],
        ],
      ),
    );
  }
}