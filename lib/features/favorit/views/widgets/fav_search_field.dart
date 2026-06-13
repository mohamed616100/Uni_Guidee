import 'package:bloc_statemanagement/core/functions/custom_navigation.dart';
import 'package:bloc_statemanagement/features/favorit/cubit/fav_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bloc_statemanagement/core/theme/app_colors.dart';

class FavSearchField extends StatefulWidget {
  const FavSearchField({super.key});

  @override
  State<FavSearchField> createState() => _FavSearchFieldState();
}

class _FavSearchFieldState extends State<FavSearchField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 54.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    offset: const Offset(0, 1),
                    blurRadius: 2,
                    spreadRadius: -1,
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    offset: const Offset(0, 1),
                    blurRadius: 3,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: TextField(
                controller: _controller,
                textDirection: TextDirection.rtl,
                textAlignVertical: TextAlignVertical.center,
                style: GoogleFonts.ibmPlexSansArabic(
                  fontSize: 14.sp,
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  hintText: "دور في المفضله",
                  hintTextDirection: TextDirection.rtl,
                  hintStyle: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 14.sp,
                    color: AppColors.onSubTextTab,
                    fontWeight: FontWeight.w400,
                  ),
                  prefixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                    onPressed: () {
                      _controller.clear();
                      setState(() {});
                      FavoriteCubit.get(context).getFavUniversities();
                    },
                    icon: Icon(
                      Icons.close,
                      color: AppColors.onSubTextTab,
                      size: 20.sp,
                    ),
                  )
                      : Icon(
                    Icons.search,
                    color: AppColors.onSubTextTab,
                    size: 22.sp,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                ),
                onChanged: (value) {
                  setState(() {});
                  if (value.isEmpty) {
                    FavoriteCubit.get(context).getFavUniversities();
                  } else {
                    FavoriteCubit.get(context).getFavUniversities(
                      search: value,
                    );
                  }
                },
                onSubmitted: (value) {
                  if (value.isNotEmpty) {
                    FavoriteCubit.get(context).getFavUniversities(
                      search: value,
                    );                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}