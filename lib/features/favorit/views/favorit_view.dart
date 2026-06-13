import 'package:bloc_statemanagement/features/favorit/views/widgets/fav_filter_row.dart';
import 'package:bloc_statemanagement/features/favorit/views/widgets/fav_search_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bloc_statemanagement/core/widgets/ask_fahim_button.dart';
import 'widgets/fav_list.dart';

class FavoritView extends StatelessWidget {
  const FavoritView({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ResultOfunvsearchFavBody();
  }
}

class _ResultOfunvsearchFavBody extends StatelessWidget {
  const _ResultOfunvsearchFavBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEEF5E3),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 12.h),
                const FavSearchField(),
                SizedBox(height: 12.h),
                const FavFilterRow(),
                SizedBox(height: 12.h),
                SizedBox(height: 8.h),
                const FavList(),
              ],
            ),
          ),
          Positioned(
            bottom: 24.h,
            left: 24.w,
            child: const AskFahimButton(),
          ),
        ],
      ),
    );
  }
}