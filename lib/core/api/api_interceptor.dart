import 'dart:developer';

import 'package:bloc_statemanagement/core/api/api_key.dart';
import 'package:bloc_statemanagement/core/helper/cache/cache_helper.dart';
import 'package:bloc_statemanagement/features/Auth/Login/views/login_view.dart';
import 'package:bloc_statemanagement/main.dart';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiInterceptor extends Interceptor {

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {

    final token = CacheHelper().getData(key: ApiKeys.token);

    if (token != null &&
        token.isNotEmpty &&
        token != 'guest') {

      options.headers['Authorization'] =
      'Bearer $token';

      log('✓ Token Added');
    }

    handler.next(options);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {

    if (err.response?.statusCode == 401) {

      await CacheHelper().removeData(
        key: ApiKeys.token,
      );

      ScaffoldMessenger.of(
        navigatorKey.currentContext!,
      ).showSnackBar(

        SnackBar(
          content: const Text(
            "انتهت الجلسة، سجل دخولك مرة أخرى",
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );

      await Future.delayed(
        const Duration(seconds: 2),
      );

      navigatorKey.currentState?.pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const LoginView(),
        ),
            (route) => false,
      );
    }

    handler.next(err);
  }
}