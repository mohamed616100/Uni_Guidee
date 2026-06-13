import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import '../../manager/un_cubit.dart';
import '../../manager/un_states.dart';

class UnCountRow extends StatelessWidget {
  const UnCountRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UniversitiesCubit, UniversitiesState>(
      builder: (context, state) {
        final count = state is UniversitiesSuccess
            ? state.universities.length
            : 0;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'عدد $count جامعة مطابقة',
                style: GoogleFonts.ibmPlexSansArabic(
                  fontSize: 13.sp,
                  color: AppColors.onSubTextTab,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}