
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../features/favorit/cubit/fav_cubit.dart';
import '../../../../../features/favorit/cubit/fav_states.dart';
import '../../../../../features/result_ofunvsearch/data/model/un_model.dart';
import '../../../../theme/app_colors.dart';


class FavoriteButton extends StatefulWidget {
  const FavoriteButton({
    super.key,
    required this.item,
  });

  final UniversityModel item;

  @override
  State<FavoriteButton> createState() =>
      _FavoriteButtonState();
}

class _FavoriteButtonState
    extends State<FavoriteButton> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {

      if (!mounted) return;

      FavoriteCubit.get(context)
          .setInitialFavorites(
        id: widget.item.id,
        isFav: widget.item.isFavForMe,
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<
        FavoriteCubit,
        FavoriteState>(

      buildWhen: (previous, current) {

        if (current is FavoriteLoading) {
          return current.universityId ==
              widget.item.id;
        }

        if (current is FavoriteUpdated) {
          return current.universityId ==
              widget.item.id;
        }

        if (current is FavoriteError) {
          return current.universityId ==
              widget.item.id;
        }

        return false;
      },

      builder: (context, state) {

        final cubit =
        FavoriteCubit.get(context);

        final isFav =
        cubit.isFavorite(
          widget.item.id,
        );

        final isLoading =
            state is FavoriteLoading &&
                state.universityId ==
                    widget.item.id;

        return GestureDetector(

          onTap: () {
            cubit.toggleFavorite(
              widget.item.id,
            );
          },

          child: AnimatedContainer(
            duration:
            const Duration(
              milliseconds: 250,
            ),

            width: 36.w,
            height: 36.h,

            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,

              boxShadow: [
                BoxShadow(
                  color: Colors.black
                      .withValues(alpha: 0.08),

                  blurRadius: 8,
                  offset:
                  const Offset(0, 2),
                ),
              ],
            ),

            child: isLoading

                ? Padding(
              padding:
              EdgeInsets.all(8.w),

              child:
              CircularProgressIndicator(
                strokeWidth: 2,
                color:
                AppColors.primaryDark,
              ),
            )

                : AnimatedScale(
              duration:
              const Duration(
                milliseconds: 200,
              ),

              scale:
              isFav ? 1.1 : 1,

              child: Icon(
                isFav
                    ? Icons.favorite_rounded
                    : Icons
                    .favorite_border_rounded,

                size: 18.sp,

                color: isFav
                    ? Colors.red
                    : AppColors.primaryDark,
              ),
            ),
          ),
        );
      },
    );
  }
}