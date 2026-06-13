// personal_data_view.dart
import 'package:bloc_statemanagement/core/api/api_key.dart';
import 'package:bloc_statemanagement/core/helper/cache/cache_helper.dart';
import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../manager/edit_cubit/personal_data_cubit.dart';
import '../manager/edit_cubit/toggle_cubit.dart';
import 'widgets/personal_data_header.dart';
import 'widgets/personal_data_avatar.dart';
import 'widgets/personal_data_fields.dart';
import 'widgets/personal_data_toggle.dart';
import 'widgets/personal_data_small_fields.dart';
import 'widgets/personal_data_save_button.dart';

class PersonalDataView extends StatelessWidget {
  const PersonalDataView({
    super.key,
    required this.name,
    required this.email,
    required this.educationType,
  });

  final String name;
  final String email;
  final String educationType;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PersonalDataCubit(),
      child: _PersonalDataBody(
        name: name,
        email: email,
        educationType: educationType,
      ),
    );
  }
}

class _PersonalDataBody extends StatelessWidget {
  const _PersonalDataBody({
    required this.name,
    required this.email,
    required this.educationType,
  });

  final String name;
  final String email;
  final String educationType;

  @override
  Widget build(BuildContext context) {
    final userId = CacheHelper().getData(key: ApiKeys.userId);
    final governorate = CacheHelper().getData(key: "governorate_$userId") ??
        "القاهرة";
    final percentage = CacheHelper().getData(key: "percentage_$userId") ??
        "90%";
    final age = CacheHelper().getData(key: "age_$userId") ?? "23 سنة";


    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => PersonalDataCubit(),
        ),
        BlocProvider(
          create: (context) => ToggleCubit(
            isScience: educationType == "science",
          ),
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.onBackground,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 20.h),
                const PersonalDataHeader(),
                SizedBox(height: 28.h),
                const PersonalDataAvatar(),
                SizedBox(height: 32.h),
                PersonalDataFields(name: name, email: email),
                SizedBox(height: 24.h),
                PersonalDataToggle(
                  educationType: educationType,
                ),
                SizedBox(height: 24.h),
                PersonalDataSmallFields(
                  governorate: governorate,
                  percentage: percentage,
                  age: age,
                ),
                SizedBox(height: 28.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "مجالات الاهتمام",
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  "(اختر 3 على الأقل)",
                  style: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 13.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 28.h),
                const PersonalDataSaveButton(),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}