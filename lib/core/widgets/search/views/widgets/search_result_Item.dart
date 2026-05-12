import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../functions/type _unv.dart';
import '../../../../theme/app_colors.dart';
import '../../data/model/search_model.dart';

class SearchResultItem extends StatelessWidget {
  const SearchResultItem({super.key, required this.item});

  final SearchModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff154618).withValues(alpha: 0.05),
            offset: const Offset(0, 2),
            blurRadius: 4,
            spreadRadius: -2,
          ),
          BoxShadow(
            color: const Color(0xff154618).withValues(alpha: 0.05),
            offset: const Offset(0, 4),
            blurRadius: 6,
            spreadRadius: -1,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: const Color(0xffF5C518),
                          size: 20.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          item.rate.toString(),
                          style: GoogleFonts.ibmPlexSansArabic(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: getBadgeColor(item.universityType),
                        borderRadius: BorderRadius.circular(20.r),
                        border: item.universityType == "أهلي"
                            ? Border.all(
                                color: AppColors.primaryDark,
                                width: 1.5,
                              )
                            : null,
                      ),
                      child: Text(
                        item.universityType,
                        style: GoogleFonts.ibmPlexSansArabic(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: getBadgeTextColor(item.universityType),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8.h),

                Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  style: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),

                SizedBox(height: 4.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: Text(
                        item.location,
                        textDirection: TextDirection.rtl,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.ibmPlexSansArabic(
                          fontSize: 13.sp,
                          color: AppColors.onSubTextTab,
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.location_on_outlined,
                      color: AppColors.onSubTextTab,
                      size: 14.sp,
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 44.w,
                      height: 44.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade100,
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          item.universityImage,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.account_balance,
                            size: 20.sp,
                            color: AppColors.onSubTextTab,
                          ),
                        ),
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "متوسط المصاريف",
                          style: GoogleFonts.ibmPlexSansArabic(
                            fontSize: 12.sp,
                            color: AppColors.onSubTextTab,
                          ),
                        ),
                        Text(
                          "${item.yearlyExpenses} EGP",
                          style: GoogleFonts.ibmPlexSansArabic(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(width: 12.w),

          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18.r),
                child: Image.network(
                  item.universityImage,
                  width: 128.w,
                  height: 128.h,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 128.w,
                    height: 128.h,
                    color: Colors.grey.shade200,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 8.h,
                right: 8.w,
                child: Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.favorite_border_rounded,
                    size: 16.sp,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
