// widgets/personal_data_toggle.dart
import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../manager/edit_cubit/toggle_cubit.dart';
import '../../manager/edit_cubit/toggle_states.dart';


class PersonalDataToggle extends StatelessWidget {
  const PersonalDataToggle({
    super.key,
    required this.educationType,
  });

  final String educationType;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToggleCubit, ToggleState>(
      builder: (context, state) {
        final s = state as ToggleInitial;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _title("الشعبة الدراسية"),
            SizedBox(height: 10.h),
            _toggle(
              context: context,
              rightText: "علمي",
              leftText: "أدبي",
              selectedRight: s.isScience,
              onTapRight: () =>
                  ToggleCubit.get(context).setEducationType(true),
              onTapLeft: () =>
                  ToggleCubit.get(context).setEducationType(false),
            ),
            SizedBox(height: 24.h),
          ],
        );
      },
    );
  }

  Widget _title(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        title,
        style: GoogleFonts.ibmPlexSansArabic(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.primaryDark,
        ),
      ),
    );
  }

  Widget _toggle({
    required BuildContext context,
    required String rightText,
    required String leftText,
    required bool selectedRight,
    required VoidCallback onTapRight,
    required VoidCallback onTapLeft,
  }) {
    return Container(
      height: 58.h,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xffE7E7E7)),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onTapRight,
              child: Container(
                decoration: BoxDecoration(
                  color: selectedRight ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: selectedRight
                      ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                      : [],
                ),
                child: Center(
                  child: Text(
                    rightText,
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 14.sp,
                      fontWeight: selectedRight
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: selectedRight
                          ? AppColors.primaryDark
                          : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onTapLeft,
              child: Container(
                decoration: BoxDecoration(
                  color: !selectedRight ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: !selectedRight
                      ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                      : [],
                ),
                child: Center(
                  child: Text(
                    leftText,
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 14.sp,
                      fontWeight: !selectedRight
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: !selectedRight
                          ? AppColors.primaryDark
                          : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}