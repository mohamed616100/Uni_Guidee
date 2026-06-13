import 'package:bloc_statemanagement/core/widgets/search/views/widgets/search_empty_widget.dart';
import 'package:bloc_statemanagement/core/widgets/search/views/widgets/search_result_Item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bloc_statemanagement/core/theme/app_colors.dart';
import '../../../../core/widgets/search/views/widgets/fav_button.dart';
import '../../../../core/widgets/search/views/widgets/search_loading_widget.dart';
import '../../manager/un_cubit.dart';
import '../../manager/un_states.dart';

class UnList extends StatelessWidget {
  const UnList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<UniversitiesCubit, UniversitiesState>(
        builder: (context, state) {
          if (state is UniversitiesLoading) {
            return SearchLoadingWidget();
          }
          if (state is UniversitiesError) {
            return Center(
              child: Text(
                state.error,
                style: GoogleFonts.ibmPlexSansArabic(
                  color: AppColors.primaryDark,
                ),
              ),
            );
          }
          if (state is UniversitiesSuccess) {
            if (state.universities.isEmpty) {
              return SearchEmptyWidget();
            }
            return ListView.separated(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 100.h),
              itemCount: state.universities.length,
              separatorBuilder: (_, __) => SizedBox(height: 14.h),
              itemBuilder: (context, index) {
                return SearchResultItem(item: state.universities[index],favoriteButton: Positioned(
                    right: 6,
                    top: 6,
                    child: FavoriteButton(
                      item: state.universities[index],
                    )
                ),);
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}