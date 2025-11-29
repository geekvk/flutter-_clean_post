import 'dart:developer';

import 'package:clean_post_app/config/constants/endpoints.dart';
import 'package:dio/dio.dart';

abstract class ApiService {
    final Dio _dio = Dio();
    
    ApiService(){
      _dio.options.baseUrl = Endpoints.baseUrl;
      _dio.options.connectTimeout = const Duration(seconds: 5);
      _dio.options.receiveTimeout = const Duration(seconds: 3);

      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          logPrint: (obj) => log(obj.toString())
        )
      );
    }

    
}