import 'package:bloc_statemanagement/features/favorit/views/favorit_view.dart';
import 'package:bloc_statemanagement/features/news_shine_view/views/news_shine_view.dart';
import 'package:bloc_statemanagement/features/profile/views/profile_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../main.dart';
import '../../favorit/cubit/fav_cubit.dart';
import '../../home/views/home_view.dart';

class NavCubit extends Cubit<int> {
  NavCubit() : super(0);

  static NavCubit get(context) => BlocProvider.of(context);

  final homeController = ScrollController();
/*
  final newsController = ScrollController();
*/
  final favController = ScrollController();
  final profileController = ScrollController();

  void changeNav(int index) {

    emit(index);

    if (index == 1) {

      FavoriteCubit
          .get(navigatorKey.currentContext!)
          .getFavUniversities();
    }
  }
  void scrollToTop(int index) {
    ScrollController controller;

    switch (index) {
      case 0:
        controller = homeController;
        break;

     /* case 1:
        controller = newsController;
        break;*/

      case 2:
        controller = favController;
        break;

      case 3:
        controller = profileController;
        break;

      default:
        controller = homeController;
    }

    if (controller.hasClients) {
      controller.animateTo(
        0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  List<Widget> screens = [
    HomeView(),
/*
    NewsShineView(),
*/
    FavoritView(),
    ProfileView(),
  ];
}