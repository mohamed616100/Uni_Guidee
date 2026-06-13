import 'package:bloc_statemanagement/core/constants/asset_constants.dart';
import 'package:bloc_statemanagement/core/widgets/custom_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/functions/custom_navigation.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../ai_chat/views/fahim_welcome_view.dart';

class AiAssistantCard extends StatelessWidget {
  const AiAssistantCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),

        gradient: const LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [
            Color(0xff0F4A16),
            Color(0xff2D6B25),
          ],
        ),

        border: Border.all(
          color: const Color(0xff154618),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        textDirection: TextDirection.rtl,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      "مساعدك الذكي",
                      style: GoogleFonts.ibmPlexSansArabic(
                        color: AppColors.primary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  "محتار تختار كليتك؟",
                  textDirection: TextDirection.rtl,
                  style: GoogleFonts.ibmPlexSansArabic(
                    color: AppColors.primary,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),

                SizedBox(height: 8.h),
                Text(
                  "فهيم هيقارن بين الجامعات ويقترحلك\nالأفضل لمجموعك.",
                  textDirection: TextDirection.rtl,
                  style: GoogleFonts.ibmPlexSansArabic(
                    color: Colors.white.withOpacity(0.92),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),

                SizedBox(height: 14.h),
                InkWell(
                  onTap: () {
                    customPush(context, const FahimWelcomeView());
                  },
                  child: Container(
                    width: 150.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: const Color(0xffAFEC70),
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xffAFEC70).withOpacity(0.20),
                          offset: const Offset(0, 4),
                          blurRadius: 6,
                          spreadRadius: -4,
                        ),
                        BoxShadow(
                          color: const Color(0xffAFEC70).withOpacity(0.20),
                          offset: const Offset(0, 10),
                          blurRadius: 15,
                          spreadRadius: -3,
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      textDirection: TextDirection.rtl,
                      children: [
                        Text(
                          "دردش مع فهيم",
                          style: GoogleFonts.ibmPlexSansArabic(
                            color: AppColors.primaryDark,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        CustomSvg(
                          path: Assets.assetsIconsAiGenerationIcon,
                          width: 18.w,
                          height: 18.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: CustomSvg(
              path: Assets.assetsImagesAiChat,
            ),
          ),
        ],
      ),
    );
  }
}