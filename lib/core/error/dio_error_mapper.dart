import 'package:dio/dio.dart';
import 'failures.dart';

Failure mapDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkFailure("Connection timeout");

    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;

      if (statusCode == 401) {
        return const UnauthorizedFailure("Session expired");
      }

      return ServerFailure(error.response?.data['message'] ?? "Server error");

    default:
      return const ServerFailure("Unexpected error occurred");
  }
}
