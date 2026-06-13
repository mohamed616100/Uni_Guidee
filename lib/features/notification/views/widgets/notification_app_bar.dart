import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/functions/custom_navigation.dart';
import '../../../../core/theme/app_colors.dart';

class NotificationAppBar
    extends StatelessWidget {

  const NotificationAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.symmetric(
        horizontal: 20.w,
      ),

      child: Row(
        children: [

          GestureDetector(
            onTap: () {
              customPop(context);
            },

            child: Container(
              width: 46.w,
              height: 46.h,

              decoration:
              const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.arrow_back,
              ),
            ),
          ),

          const Spacer(),

          Text(
            "الإشعارات",

            style:
            GoogleFonts.ibmPlexSansArabic(

              fontSize: 26.sp,

              fontWeight:
              FontWeight.bold,

              color:
              AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}