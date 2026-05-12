import 'package:bloc_statemanagement/core/functions/custom_navigation.dart';
import 'package:bloc_statemanagement/core/widgets/search/views/widgets/search_empty_widget.dart';
import 'package:bloc_statemanagement/core/widgets/search/views/widgets/search_loading_widget.dart';
import 'package:bloc_statemanagement/core/widgets/search/views/widgets/search_result_Item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../../ask_fahim_button.dart';
import '../manager/search_cubit.dart';
import '../manager/search_states.dart';

class CustomSearchDelegate extends SearchDelegate {
  final SearchCubit cubit;

  CustomSearchDelegate(this.cubit);

  @override
  String? get searchFieldLabel => "ابحث عن جامعة، كلية أو تخصص";

  @override
  TextStyle? get searchFieldStyle {
    return GoogleFonts.ibmPlexSansArabic(
      fontSize: 14.sp,
      color: AppColors.primaryDark,
      fontWeight: FontWeight.w500,
    );
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      scaffoldBackgroundColor: const Color(0xffEEF5E3),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xffEEF5E3),
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w),
        prefixIconColor: AppColors.primaryDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.r),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _withShadow(Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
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
      child: child,
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () {
            query = "";
            cubit.resetSearch();
            showSuggestions(context);
          },
          icon: Icon(Icons.close, color: AppColors.onSubTextTab),
        ),
      IconButton(
        onPressed: () {
          if (query.isNotEmpty) {
            showResults(context);
          }
        },
        icon: Icon(Icons.search, color: AppColors.primaryDark),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        customPop(context);
        cubit.resetSearch();
      },
      icon: Icon(Icons.arrow_back, color: AppColors.primaryDark),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    cubit.search(query);
    return _buildBody();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      cubit.resetSearch();
    } else {
      cubit.searchOnly(query);
    }
    return _buildBody();
  }

  Widget _buildBody() {
    return Stack(
      children: [
        BlocBuilder<SearchCubit, SearchState>(
          bloc: cubit,
          builder: (context, state) {
            if (state is SearchInitial) {
              return _buildHistory(context);
            }
            if (state is SearchLoading) {
              return const SearchLoadingWidget();
            }
            if (state is SearchError) {
              return Center(child: Text(state.error));
            }
            if (state is SearchSuccess) {
              if (state.results.isEmpty) {
                return const SearchEmptyWidget();
              }
              return _buildResults(state);
            }
            return const SizedBox();
          },
        ),
        Positioned(
          bottom: 50.h,
          left: 25.w,
          child: const AskFahimButton(),
        ),
      ],
    );
  }

  Widget _buildHistory(BuildContext context) {
    final history = cubit.getHistory();

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () async {
                  await cubit.clearHistory();
                },
                child: Text(
                  "مسح الكل",
                  style: GoogleFonts.ibmPlexSansArabic(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.red,
                  ),
                ),
              ),
              Text(
                "عمليات البحث الأخيرة",
                style: GoogleFonts.ibmPlexSansArabic(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
              itemCount: history.length,
              separatorBuilder: (_, __) => SizedBox(height: 12.h),
              itemBuilder: (_, index) {
                final item = history[index];
                return Dismissible(
                  key: Key(item),
                  direction: DismissDirection.startToEnd,
                  onDismissed: (_) async {
                    await cubit.removeHistoryItem(item);
                  },
                  background: Container(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Icon(Icons.delete, color: Colors.white, size: 24.sp),
                  ),
                  child: _withShadow(
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 18.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Icon(Icons.history, color: Colors.green, size: 20.sp),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              item,
                              textDirection: TextDirection.rtl,
                              style: GoogleFonts.ibmPlexSansArabic(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              query = item;
                              showResults(context);
                              cubit.search(item);
                            },
                            child: Icon(Icons.north_west, color: AppColors.primaryDark),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults(SearchSuccess state) {
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemBuilder: (context, index) {
        final item = state.results[index];
        return SearchResultItem(item: item);
      },
      separatorBuilder: (_, __) => SizedBox(height: 14.h),
      itemCount: state.results.length,
    );
  }
}