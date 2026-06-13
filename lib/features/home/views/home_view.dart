import 'package:bloc_statemanagement/features/home/manger/university_trendy_cubit/university_trendy_cubit.dart';
import 'package:bloc_statemanagement/features/home/views/widgets/ai_assistant_card.dart';
import 'package:bloc_statemanagement/features/home/views/widgets/browse_universities_card.dart';
import 'package:bloc_statemanagement/features/home/views/widgets/header_widget.dart';
import 'package:bloc_statemanagement/features/home/views/widgets/text_subheader.dart';
import 'package:bloc_statemanagement/features/home/views/widgets/trending_university_card_list_view.dart';
import 'package:bloc_statemanagement/features/home/views/widgets/university_video_card.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/api/dio_consumer.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/search/data/repo/search_repo.dart';
import '../../../core/widgets/search/manager/search_cubit.dart';
import '../../../core/widgets/search/views/custom_searchfaild.dart';
import '../../layout_view/manager/nav_cubit.dart';
import '../../notification/manager/notification_cubit.dart';
import '../data/repo/university_trendy_repo.dart';
import '../manger/university_trendy_cubit/university_trendy_states.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => UniversityTrendyCubit(
            UniversityTrendyRepo(DioConsumer(dio: Dio())),
          )..getUniversities(),
        ),
        BlocProvider(
          create: (context) => SearchCubit(
            SearchRepo(DioConsumer(dio: Dio())),
          ),
        ),

      ],
      child: RefreshIndicator(
        color: AppColors.primaryDark,

        onRefresh: () async {

          await context
              .read<NotificationCubit>()
              .getNotifications();
        },
        child: Directionality(
          textDirection: TextDirection.rtl,
        
          child: CustomScrollView(
            controller: NavCubit.get(context).homeController,
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 25.w),
        
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 55.h),
        
                      HeaderWidget(),
        
                      SizedBox(height: 37.h),
        
                      TextSubheader(),
        
                      SizedBox(height: 15.h),
        
                      CustomSearchField(),
        
                      SizedBox(height: 20.h),
        
                      AiAssistantCard(),
        
                      SizedBox(height: 20.h),
        
                      BrowseUniversitiesCard(),
                      SizedBox(height: 32.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "الجامعات التريند",
                            style: GoogleFonts.ibmPlexSansArabic(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                              height: 1,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Icon(
                            Icons.trending_up,
                            color: const Color(0xffAFEC70),
                            size: 24.sp,
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: BlocBuilder<UniversityTrendyCubit, UniversityTrendyState>(
                  builder: (context, state) {
                    if (state is UniversityLoading) {
        
                      return SizedBox(
        
                        height: 157.h,
        
                        child: ListView.separated(
        
                          scrollDirection: Axis.horizontal,
        
                          padding: EdgeInsets.symmetric(
                            horizontal: 25.w,
                          ),
        
                          itemCount: 4,
        
                          separatorBuilder: (_, __) =>
                              SizedBox(width: 12.w),
        
                          itemBuilder: (context, index) {
        
                            return Shimmer.fromColors(
        
                              baseColor: Colors.grey.shade300,
        
                              highlightColor:
                              Colors.grey.shade100,
        
                              child: Container(
        
                                width: 200.w,
                                height: 74.h,
        
                                decoration: BoxDecoration(
        
                                  color: Colors.white,
        
                                  borderRadius:
                                  BorderRadius.circular(16.r),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    if (state is UniversityError) {
                      return Center(child: Text(state.error));
                    }
                    if (state is UniversitySuccess) {
                      return TrendingUniversityCardListView(
                        university: state.universities,
                      );
                    }
                    return Container();
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.w),
                  child: Column(
                    children: [
                      SizedBox(height: 32.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "جديد دليلك الجامعي",
                            style: GoogleFonts.ibmPlexSansArabic(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                              height: 1,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Icon(
                            Icons.newspaper_rounded,
                            color: AppColors.onSubTextTab,
                            size: 22.sp,
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),
                      UniversityVideoCard(),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
