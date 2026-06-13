import 'package:bloc_statemanagement/features/result_ofunvsearch/views/widgets/un_filter_row.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bloc_statemanagement/core/widgets/ask_fahim_button.dart';
import '../../../core/api/dio_consumer.dart';
import '../data/repo/un_repo.dart';
import '../manager/un_cubit.dart';
import 'widgets/un_search_field.dart';
import 'widgets/un_count_row.dart';
import 'widgets/un_list.dart';

class ResultOfunvsearchView extends StatelessWidget {
  const ResultOfunvsearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UniversitiesCubit(
        UniversitiesRepo(
          DioConsumer(dio: Dio()),
        ),
      )..getUniversities(),
      child: const _ResultOfunvsearchBody(),
    );
  }
}

class _ResultOfunvsearchBody extends StatelessWidget {
  const _ResultOfunvsearchBody();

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
                const UnSearchField(),
                SizedBox(height: 12.h),
                const UnFilterRow(),
                SizedBox(height: 12.h),
                const UnCountRow(),
                SizedBox(height: 8.h),
                const UnList(),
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