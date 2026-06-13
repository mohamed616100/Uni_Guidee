import 'package:bloc_statemanagement/core/widgets/search/views/widgets/search_empty_widget.dart';
import 'package:bloc_statemanagement/core/widgets/search/views/widgets/search_result_Item.dart';
import 'package:bloc_statemanagement/features/favorit/cubit/fav_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/search/views/widgets/fav_button.dart';
import '../../../../core/widgets/search/views/widgets/search_loading_widget.dart';
import '../../cubit/fav_states.dart';
class FavList extends StatelessWidget {
  const FavList({super.key});
  @override
  Widget build(BuildContext context) {

    return Expanded(
      child: BlocBuilder<
          FavoriteCubit,
          FavoriteState>(

        builder: (context, state) {

          final cubit =
          FavoriteCubit.get(context);

          if (state is UniversitiesLoading &&
              cubit.universities.isEmpty) {

            return SearchLoadingWidget();
          }

          if (state is UniversitiesError) {

            return Center(
              child: Text(state.error),
            );
          }

          if (cubit.universities.isEmpty) {
            return SearchEmptyWidget();
          }

          return ListView.separated(

            padding: EdgeInsets.fromLTRB(
              16.w,
              8.h,
              16.w,
              100.h,
            ),

            itemCount:
            cubit.universities.length,

            separatorBuilder:
                (_, __) =>
                SizedBox(height: 14.h),

            itemBuilder: (context, index) {

              final item =
              cubit.universities[index];

              return SearchResultItem(

                item: item,

                favoriteButton: Positioned(
                  right: 6,
                  top: 6,

                  child: FavoriteButton(
                    item: item,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}