
import 'package:bloc_proj/2/core/utils/constants.dart';
import 'package:dio/dio.dart';

class RestClientService1 {
  final Dio dio;

  RestClientService1(this.dio){

    dio.options.baseUrl = AppConstants1.baseUrl;

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print("URL: ${options.uri}");
          print("DATA: ${options.data}");
          return handler.next(options);
        },
        onError: (error, handler) {
          if(error.type == DioExceptionType.connectionTimeout) {
            throw NetworkException();
          }
        },
      )
    );
  }
}