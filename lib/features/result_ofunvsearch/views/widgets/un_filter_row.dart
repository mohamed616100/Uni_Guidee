import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import '../../manager/un_cubit.dart';

class UnFilterRow extends StatefulWidget {
  const UnFilterRow({super.key});

  @override
  State<UnFilterRow> createState() => _UnFilterRowState();
}

class _UnFilterRowState extends State<UnFilterRow> {
  String _selected = 'الكل';


  final List<Map<String, String>> _filters = [
    {'label': 'الكل', 'value': ''},
    {'label': 'حكومي', 'value': 'Public'},
    {'label': 'خاص', 'value': 'Private'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemCount: _filters.length,
          separatorBuilder: (_, __) => SizedBox(width: 8.w),
          itemBuilder: (context, index) {
            final filter = _filters[index];
            final label = filter['label']!;
            final value = filter['value']!;
            final isSelected = _selected == label;
            return GestureDetector(
              onTap: () {
                setState(() => _selected = label);
                if (value.isEmpty) {
                  UniversitiesCubit.get(context).getUniversities();
                } else {
                  // ✅ بيبعت انجليزي للـ API
                  UniversitiesCubit.get(context)
                      .getUniversities(search: value);
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      offset: const Offset(0, 1),
                      blurRadius: 3,
                    ),
                  ],
                ),
                child: Text(
                  label,
                  style: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? AppColors.primaryDark
                        : AppColors.onSubTextTab,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}