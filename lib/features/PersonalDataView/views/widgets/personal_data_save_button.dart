import 'package:bloc_statemanagement/core/api/api_key.dart';
import 'package:bloc_statemanagement/core/helper/cache/cache_helper.dart';
import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../manager/edit_cubit/personal_data_cubit.dart';
import '../../manager/edit_cubit/toggle_cubit.dart';
import '../../manager/edit_cubit/toggle_states.dart';


class PersonalDataSaveButton extends StatelessWidget {
  const PersonalDataSaveButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xffB8F16C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.r),
          ),
          elevation: 0,
        ),
        onPressed: () => _save(context),
        child: Text(
          "حفظ التعديلات",
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryDark,
          ),
        ),
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    final userId = CacheHelper().getData(key: ApiKeys.userId);
    debugPrint('userId in save: $userId');
    debugPrint('type key: type_$userId');
    final dataCubit = PersonalDataCubit.get(context);
    final toggleState = BlocProvider
        .of<ToggleCubit>(context)
        .state as ToggleInitial;

    await CacheHelper().setData(
      key: "governorate_$userId",
      value: dataCubit.governorateController.text,
    );
    await CacheHelper().setData(
      key: "percentage_$userId",
      value: dataCubit.percentageController.text,
    );
    await CacheHelper().setData(
      key: "age_$userId",
      value: dataCubit.ageController.text,
    );
    await CacheHelper().setData(
      key: "type_$userId",
      value: toggleState.isScience ? "science" : "arts",
    );
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "تم حفظ البيانات بنجاح",
          textAlign: TextAlign.center,
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryDark,
          ),
        ),
        backgroundColor: const Color(0xffB8F16C),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
