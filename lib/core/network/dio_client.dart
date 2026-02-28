// import 'package:dio/dio.dart';
// import 'package:hrms/core/network/auth_interceptor.dart';

// class DioClient {
//   final Dio dio;

//   DioClient(AuthInterceptor authInterceptor)
//     : dio = Dio(
//         BaseOptions(
//           baseUrl: "https://hmca-api.hezee.co.in/api",
//           connectTimeout: const Duration(seconds: 15),
//           receiveTimeout: const Duration(seconds: 15),
//           responseType: ResponseType.json,
//         ),
//       ) {
//     dio.interceptors.add(authInterceptor);
//   }
// }

import 'package:dio/dio.dart';
import 'package:hrms/core/network/auth_interceptor.dart';

class DioClient {
  final Dio dio;

  DioClient(AuthInterceptor authInterceptor)
    : dio = Dio(
        BaseOptions(
          // baseUrl: "https://hmca-api.hezee.co.in/api",
          baseUrl: "https://eckw4okoo00oggoksocgg4c4.82.29.160.6.sslip.io/api",
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          responseType: ResponseType.json,
        ),
      ) {
    // 1. Add your custom AuthInterceptor for authentication/token handling
    dio.interceptors.add(authInterceptor);

    // 2. Add the LogInterceptor for comprehensive logging
    // This will print request, response, and error information to the console/logs
    dio.interceptors.add(
      LogInterceptor(
        request: true, // Log request information (method, path, headers)
        requestHeader: true, // Log request headers
        requestBody: true, // Log request body (data)
        responseHeader: true, // Log response headers
        responseBody: true, // Log response body (data)
        error: true, // Log errors
        // By default, the logger prints to dart:developer.log,
        // which is often useful in Flutter/Dart
      ),
    );
  }
}
