import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import 'package:bloc_statemanagement/features/university_details/views/widgets/university_alumni_tab.dart';
import 'package:bloc_statemanagement/features/university_details/views/widgets/university_app_bar.dart';
import 'package:bloc_statemanagement/features/university_details/views/widgets/university_colleges_tab.dart';
import 'package:bloc_statemanagement/features/university_details/views/widgets/university_overview_tab.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/api/dio_consumer.dart';
import '../../../core/widgets/ask_fahim_button.dart';
import '../../favorit/cubit/fav_cubit.dart';
import '../../favorit/cubit/fav_states.dart';
import '../../result_ofunvsearch/data/model/un_model.dart';
import '../data/repo/colleges_repo.dart';
import '../data/repo/graduates_repo.dart';
import '../data/repo/university_life_repo.dart';
import '../manager/colleges_cubit/colleges_cubit.dart';
import '../manager/graduates_cubit/graduates_cubit.dart';
import '../manager/university_life_cubit/university_life_cubit.dart';


class UniversityDetailsScreen extends StatefulWidget {
  const UniversityDetailsScreen({super.key, required this.university});
  final UniversityModel university;

  @override
  State<UniversityDetailsScreen> createState() => _UniversityDetailsScreenState();
}

class _UniversityDetailsScreenState extends State<UniversityDetailsScreen> {
  int _selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
  providers: [
    BlocProvider(
  create: (context) =>   CollegesCubit(
      CollegesRepo(
          DioConsumer(dio: Dio())
      )
  )..getColleges(universityId: widget.university.id),
),
    BlocProvider(
      create: (context) => GraduatesCubit(
        GraduatesRepo(
          DioConsumer(dio: Dio()),
        ),
      )..getGraduates(universityId: widget.university.id),
    ),
    BlocProvider(
      create: (context) => UniversityLifeCubit(
        UniversityLifeRepo(
          DioConsumer(dio: Dio()),
        ),
      )..getUniversityLife(universityId: widget.university.id),
    ),

  ],
  child: Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Header: Switches between Large and Compact with AnimatedSwitcher
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, -0.1),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: UniversityHeader(
                key: ValueKey<bool>(_selectedTabIndex != 0),
                isCompact: _selectedTabIndex != 0,
                selectedTabIndex: _selectedTabIndex,
                university: widget.university,
                onBack: () => Navigator.maybePop(context),
                onLogoClick: () => setState(() => _selectedTabIndex = 0),
              ),
            ),
            // Info Section (Tag, Name, Location) - Only for Overview Tab
            AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: _selectedTabIndex == 0 ? 1.0 : 0.0,
              child: Visibility(
                visible: _selectedTabIndex == 0,
                child: _buildOverviewInfo(),
              ),
            ),

            // Custom Tab Bar
            _buildTabBar(),
             Divider(height: 1.h),

            // Tab Content with AnimatedSwitcher for smooth transition
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                switchInCurve: Curves.easeIn,
                switchOutCurve: Curves.easeOut,
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.05, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: SingleChildScrollView(
                  key: ValueKey<int>(_selectedTabIndex),
                  child: _buildTabContent(),
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: _buildFAB(),
        bottomNavigationBar: _buildBottomBar(),
      ),
    ),
);
  }

  Widget _buildOverviewInfo() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 55, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  widget.university.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF004D40),
                  ),
                ),

                SizedBox(height: 4.h),

                Row(
                  children: [

                    Icon(
                      Icons.location_on_outlined,
                      size: 16.sp,
                      color: Colors.grey,
                    ),

                    SizedBox(width: 4.w),

                    Expanded(
                      child: Text(
                        widget.university.location,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.ibmPlexSansArabic(
                          color: Colors.grey,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(width: 10.w),

          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 8.h,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFA3E671),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              widget.university.type,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.ibmPlexSansArabic(
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildTabItem('نبذة عامة', 0),
          _buildTabItem('الكليات والمصاريف', 1),
          _buildTabItem('الخريجين', 2),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    bool isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Column(
        children: [
          Text(
            title,
            style: GoogleFonts.ibmPlexSansArabic(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 16,
              color: isSelected ? const Color(0xFF004D40) : Colors.grey,
            ),
          ),
           SizedBox(height: 6.h),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 3.h,
            width: isSelected ? 70 : 0.w,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF004D40) : Colors.transparent,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return OverviewTab(
          university: widget.university,
        );
      case 1:
        return CollegesTab(
          universityId: widget.university.id,
        );
      case 2:
        return const AlumniTab();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildFAB() {
    return AskFahimButton();
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,

            child: ElevatedButton(

              onPressed: () async {

                String link =
                    widget.university.website;

                if (link.isEmpty) return;

                final Uri url =
                Uri.parse(link);

                await launchUrl(

                  url,

                  mode: LaunchMode.externalApplication,                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xFFA3E671),

                foregroundColor: Colors.black,

                elevation: 0,

                padding:
                const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                ),
              ),

              child: Text(
                'قدم الآن',

                style:
                GoogleFonts.ibmPlexSansArabic(
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            flex: 1,

            child: BlocBuilder<
                FavoriteCubit,
                FavoriteState>(

              builder: (context, state) {

                final cubit =
                FavoriteCubit.get(context);

                final isFav =
                cubit.isFavorite(
                  widget.university.id,
                );

                final isLoading =

                    state is FavoriteLoading &&

                        state.universityId ==
                            widget.university.id;

                return OutlinedButton.icon(

                  onPressed: isLoading
                      ? null
                      : () {

                    cubit.toggleFavorite(
                      widget.university.id,
                    );
                  },

                  icon: isLoading

                      ? SizedBox(
                    width: 18.w,
                    height: 18.h,

                    child:
                    CircularProgressIndicator(
                      strokeWidth: 2,
                      color:AppColors.onBackground,
                    ),
                  )

                      : Icon(

                    isFav
                        ? Icons.bookmark
                        : Icons.bookmark_border,

                    color:AppColors.onBackground,
                  ),

                  label: Text(

                    isFav
                        ? 'محفوظة'
                        : 'المفضلة',

                    style: GoogleFonts.ibmPlexSansArabic(
                      color: AppColors.onBackground,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style:
                  OutlinedButton.styleFrom(
                    backgroundColor: AppColors.primaryDark,

                    padding:
                    EdgeInsets.symmetric(
                      vertical: 16.h,
                    ),

                    side: const BorderSide(
                      color: AppColors.onBackground,
                      width: 1.5,
                    ),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(14),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
