import 'package:dio/dio.dart';
import 'package:hrms/core/network/auth_interceptor.dart';

class DioClient {
  final Dio dio;

  DioClient(AuthInterceptor authInterceptor)
    : dio = Dio(
        BaseOptions(
          baseUrl: "https://api.yourdomain.com",
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          responseType: ResponseType.json,
        ),
      ) {
    dio.interceptors.add(authInterceptor);
  }
}
