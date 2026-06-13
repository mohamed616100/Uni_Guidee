import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../manager/edit_cubit/personal_data_cubit.dart';

class PersonalDataSmallFields extends StatelessWidget {
  const PersonalDataSmallFields({
    super.key,
    required this.governorate,
    required this.percentage,
    required this.age,
  });

  final String governorate;
  final String percentage;
  final String age;

  static const List<String> _governorates = [
    "القاهرة",
    "الجيزة",
    "الإسكندرية",
    "الشرقية",
    "الدقهلية",
    "المنوفية",
    "البحيرة",
    "الغربية",
    "كفر الشيخ",
    "دمياط",
    "بورسعيد",
    "الإسماعيلية",
    "السويس",
    "شمال سيناء",
    "جنوب سيناء",
    "الفيوم",
    "بني سويف",
    "المنيا",
    "أسيوط",
    "سوهاج",
    "قنا",
    "الأقصر",
    "أسوان",
    "البحر الأحمر",
    "الوادي الجديد",
    "مطروح",
  ];

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      PersonalDataCubit.get(context).initData(
        governorate: governorate,
        percentage: percentage,
        age: age,
      );
    });

    return BlocBuilder<PersonalDataCubit, PersonalDataState>(
      builder: (context, state) {
        final cubit = PersonalDataCubit.get(context);
        return Row(
          children: [
            Expanded(
              child: _governorateField(context: context, cubit: cubit),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _smallField(
                title: "النسبة",
                controller: cubit.percentageController,
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _smallField(
                title: "العمر",
                controller: cubit.ageController,
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _governorateField({
    required BuildContext context,
    required PersonalDataCubit cubit,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w),
          child: Text(
            "المحافظة",
            style: GoogleFonts.ibmPlexSansArabic(
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryDark,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        GestureDetector(
          onTap: () => _showGovernoratePicker(context, cubit),
          child: Container(
            height: 62.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: const Color(0xffE7E7E7)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.grey.shade500,
                  size: 22.sp,
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Text(
                    cubit.governorateController.text.isEmpty
                        ? "اختر"
                        : cubit.governorateController.text,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: cubit.governorateController.text.isEmpty
                          ? Colors.grey
                          : AppColors.primaryDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showGovernoratePicker(
      BuildContext context,
      PersonalDataCubit cubit,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) {
        return Column(
          children: [
            SizedBox(height: 12.h),
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              "اختر المحافظة",
              style: GoogleFonts.ibmPlexSansArabic(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 8.h,
                ),
                itemCount: _governorates.length,
                separatorBuilder: (_, __) => Divider(
                  color: Colors.grey.shade100,
                  height: 1,
                ),
                itemBuilder: (_, index) {
                  final gov = _governorates[index];
                  final isSelected =
                      cubit.governorateController.text == gov;
                  return ListTile(
                    onTap: () {
                      cubit.updateGovernorate(gov);
                      Navigator.pop(context);
                    },
                    trailing: Text(
                      gov,
                      style: GoogleFonts.ibmPlexSansArabic(
                        fontSize: 16.sp,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? AppColors.primaryDark
                            : Colors.black87,
                      ),
                    ),
                    leading: isSelected
                        ? Icon(
                      Icons.check_circle,
                      color: AppColors.primaryDark,
                      size: 20.sp,
                    )
                        : null,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _smallField({
    required String title,
    required TextEditingController controller,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w),
          child: Text(
            title,
            style: GoogleFonts.ibmPlexSansArabic(
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryDark,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          height: 62.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(color: const Color(0xffE7E7E7)),
          ),
          child: Center(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              keyboardType: keyboardType,
              style: GoogleFonts.ibmPlexSansArabic(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryDark,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ),
      ],
    );
  }
}