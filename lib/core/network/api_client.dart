import 'package:clean_post_app/config/constants/api_constants.dart';
import 'package:dio/dio.dart';

class ApiClient {
  late final Dio dio;

  ApiClient(){
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
        receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
        headers: {
          'Content-Type' : 'application/json',
          'Accept' : 'application/json'
        }
      )
    );

    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => print(obj)
      )
    );
  }

  Future<Response> get(
    String path,{
      Map<String, dynamic>? queryParameter
    }
  ) async{
    return await dio.get(path, queryParameters: queryParameter);
  }

  Future<Response> put(
    String path,{
      dynamic data,
      Map<String, dynamic>? queryParameter
    }
  ) async{
    return await dio.put(
      path,
      data : data,
      queryParameters: queryParameter
    );
  }

  Future<Response> delete(
    String path,{
      Map<String, dynamic>? queryParameter
    }
  ) async{
    return await dio.delete(path, queryParameters: queryParameter);
  }

  Future<Response> post(
    String path,{
      dynamic data,
      Map<String, dynamic>? queryParameter
    }
  ) async{
    return await dio.post(
      path,
      data : data,
      queryParameters: queryParameter
    );
  }
}

