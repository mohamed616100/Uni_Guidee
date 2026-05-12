import 'package:bloc_statemanagement/core/constants/asset_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../theme/app_colors.dart';

class SearchEmptyWidget
    extends StatelessWidget {

  const SearchEmptyWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: EdgeInsets.symmetric(
        horizontal: 24.w,
      ),

      child: Center(
        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Image.asset(

              Assets.assetsImagesEmptySearch,

              width: 350.w,
              height: 350.h,

              fit: BoxFit.contain,
            ),

            SizedBox(height: 18.h),

            Text(

              "عفوًا، لا توجد نتائج 😔",

              textAlign: TextAlign.center,

              textDirection:
              TextDirection.rtl,

              style:
              GoogleFonts.ibmPlexSansArabic(

                fontSize: 32.sp,

                fontWeight:
                FontWeight.w700,

                color:
                AppColors.primaryDark,
              ),
            ),

            SizedBox(height: 14.h),

            Text(

              "لم نعثر على جامعات تطابق بحثك.\n"
                  "جرّب تغيير الفلتر أو توسيع نطاق البحث.",

              textAlign: TextAlign.center,

              textDirection:
              TextDirection.rtl,

              style:
              GoogleFonts.ibmPlexSansArabic(

                fontSize: 16.sp,

                fontWeight:
                FontWeight.w400,

                height: 1.8,

                color: const Color(
                  0xff7D9775,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}