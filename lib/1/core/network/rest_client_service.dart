import 'package:dio/dio.dart';
import '../error/exceptions.dart';
import '../utils/constants.dart';

class RestClientService {
  final Dio dio;

  RestClientService(this.dio) {

    dio.options.baseUrl = AppConstants.baseUrl;

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print("URL: ${options.uri}");
          print("DATA: ${options.data}");
          return handler.next(options);
        },
        onError: (error, handler) {
          if (error.type == DioExceptionType.connectionTimeout) {
            throw NetworkException();
          } else if (error.response != null) {
            throw ServerException();
          } else {
            throw UnknownException();
          }
        },
      ),
    );
  }

  Future<Response> get(String path) async => await dio.get(path);
  Future<Response> post(String path, data) async => await dio.post(path, data: data);
  Future<Response> delete(String path) async => await dio.delete(path);
  Future<Response> put(String path, data) async {
    return await dio.put(path, data: data);
  }
}