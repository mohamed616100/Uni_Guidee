import 'package:bloc_statemanagement/core/functions/custom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/asset_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_svg.dart';
import '../../features/ai_chat/views/fahim_welcome_view.dart';

class AskFahimButton extends StatelessWidget {

  const AskFahimButton({
    super.key,
  });


  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap:(){
        customPush(context, const FahimWelcomeView());
      },
      child: Container(

        width: 139.w,
        height: 56.h,
        padding: EdgeInsets.symmetric(
          horizontal:16.w,
        ),

        decoration: BoxDecoration(

          color: const Color(
            0xffA8E36B,
          ),

          borderRadius:
          BorderRadius.circular(
            100.r,
          ),

          boxShadow: [

            BoxShadow(

              color: const Color(
                0xffA8E36B,
              ).withOpacity(0.35),

              blurRadius: 30,

              offset:
              const Offset(0, 14),
            ),
          ],
        ),

        child: Row(
          textDirection:
          TextDirection.rtl,

          children: [

            Container(

              width: 32.w,
              height: 32.h,

              decoration: BoxDecoration(

                shape: BoxShape.circle,

                color: Colors.white
                    .withOpacity(0.18),
              ),

              child: Center(

                child: CustomSvg(

                  path:
                  Assets.assetsImagesAiChat,

                  width: 18.w,
                  height: 18.h,
                ),
              ),
            ),

            SizedBox(width: 12.w),

            Text(

              "اسأل فهيم",

              textDirection:
              TextDirection.rtl,

              style:
              GoogleFonts.ibmPlexSansArabic(

                fontSize: 14.sp,

                fontWeight:
                FontWeight.w700,

                color:
                AppColors.primaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}