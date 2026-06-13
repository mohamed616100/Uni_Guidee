import 'package:bloc_statemanagement/core/constants/asset_constants.dart';
import 'package:bloc_statemanagement/core/widgets/custom_svg.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/api/dio_consumer.dart';
import '../../../../core/theme/app_colors.dart';
import '../data/repo/chat_repo.dart';
import '../manager/chat_cubit.dart';
import 'chat_history_view.dart';
import 'chat_view.dart';
class FahimWelcomeView extends StatelessWidget {
  const FahimWelcomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatCubit(ChatRepo(DioConsumer(dio: Dio()))),
      child: const _FahimWelcomeBody(),
    );
  }
}

class _FahimWelcomeBody extends StatelessWidget {
  const _FahimWelcomeBody();
  static const List<Map<String, dynamic>> _quickActions = [
    {'icon': Icons.school_outlined, 'label': 'أرخص كليات هندسة؟'},
    {'icon': Icons.compare_arrows_outlined, 'label': 'مقارنة جامعات'},
    {'icon': Icons.star_outline, 'label': 'اكتشف شغفي'},
    {'icon': Icons.card_giftcard_outlined, 'label': 'منح المتفوقين'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  Text(
                    'فهيم',
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: ChatCubit.get(context),
                            child: const ChatHistoryView(),
                          ),
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.history,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    SizedBox(height: 32.h),
                    CustomSvg(path: Assets.assetsImagesAiHappy),
                    SizedBox(height: 24.h),

                    Text(
                      '👋 أهلاً بيك يا بطل!',
                      style: GoogleFonts.ibmPlexSansArabic(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryDark,
                      ),
                    ),

                    SizedBox(height: 12.h),

                    Text(
                      'أنا فهيم أفندي، دليلك الذكي عشان نختار سوا كليتك المناسبة لمستقبلك.',
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: GoogleFonts.ibmPlexSansArabic(
                        fontSize: 15.sp,
                        color: Colors.grey.shade600,
                        height: 1.6,
                      ),
                    ),

                    SizedBox(height: 40.h),

                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: 2.5,
                      children: _quickActions.map((action) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: ChatCubit.get(context),
                                  child: ChatView(
                                    initialMessage: action['label'],
                                  ),
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffF5F5F5),
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                Icon(
                                  action['icon'],
                                  color: AppColors.primaryDark,
                                  size: 20.sp,
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    action['label'],
                                    textDirection: TextDirection.rtl,
                                    style: GoogleFonts.ibmPlexSansArabic(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ✅ Input Field
            _buildInputField(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(BuildContext context) {
    final controller = TextEditingController();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 12.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (controller.text.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: ChatCubit.get(context),
                      child: ChatView(
                        initialMessage: controller.text,
                      ),
                    ),
                  ),
                );
              }
            },
            child: Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.send,
                color: AppColors.primaryDark,
                size: 20.sp,
              ),
            ),
          ),
          SizedBox(width: 8.w),

          Expanded(
            child: TextField(
              controller: controller,
              textDirection: TextDirection.rtl,
              style: GoogleFonts.ibmPlexSansArabic(fontSize: 14.sp),
              decoration: InputDecoration(
                hintText: 'اكتب رسالتك هنا...',
                hintTextDirection: TextDirection.rtl,
                hintStyle: GoogleFonts.ibmPlexSansArabic(
                  color: Colors.grey.shade400,
                  fontSize: 14.sp,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: AppColors.primaryDark),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}