import 'package:bloc_statemanagement/features/onboarding/views/screens/splach_view.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/api/dio_consumer.dart';
import 'core/helper/cache/cache_helper.dart';
import 'features/favorit/cubit/fav_cubit.dart';
import 'features/favorit/data/repo/fav_repo.dart';
import 'features/home/data/repo/home_repo.dart';
import 'features/home/manger/user_cubit/user_cubit.dart';
import 'features/notification/data/repo/notification_repo.dart';
import 'features/notification/manager/notification_cubit.dart' show NotificationCubit;

final GlobalKey<NavigatorState> navigatorKey =
GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
          UserCubit(
              HomeRepo(DioConsumer(dio: Dio())))
            ..getUser(),
        ),
        BlocProvider(
          create: (context) =>  FavoriteCubit(
            FavoriteRepo(DioConsumer(dio: Dio())),
          )..getFavUniversities(),
        ),
        BlocProvider(create: (context)=> NotificationCubit(
          NotificationRepo(
            DioConsumer(
              dio: Dio(),
            ),
          ),
        )..getNotifications(),
        )
      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            title: 'Uni Guide',
            theme: ThemeData(
              useMaterial3: false,
              primarySwatch: Colors.blue,
            ),
            home: SplachView(),
          );
        },
      ),
    );
  }
}
