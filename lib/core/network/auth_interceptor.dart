import 'dart:async';
import 'package:dio/dio.dart';
import 'package:hrms/core/session/session_manager.dart';
import 'package:hrms/core/storage/secure_storage_service.dart';
import 'package:hrms/feature/auth/data/data_sources/auth_api.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final SecureStorageService storage;
  final AuthApi authApi;
  final AuthSessionManager sessionManager;

  bool _isRefreshing = false;

  AuthInterceptor(this.dio, this.storage, this.authApi, this.sessionManager);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await storage.getToken();

    if (token != null &&
        token.isNotEmpty &&
        !options.path.contains('/login') &&
        !options.path.contains('/refresh-token')) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final request = err.requestOptions;

    // Ignore login & /refresh-token
    if (request.path.contains('/login') ||
        request.path.contains('/refresh-token')) {
      return handler.next(err);
    }

    if (statusCode != 401) {
      return handler.next(err);
    }

    // Already retried once → logout
    if (request.extra['retried'] == true) {
      await _forceLogout();
      return handler.next(err);
    }

    if (_isRefreshing) {
      return handler.next(err);
    }

    _isRefreshing = true;

    try {
      final newToken = await authApi.refreshToken();
      await storage.saveToken(newToken);

      final retryOptions = request.copyWith(
        headers: {...request.headers, 'Authorization': 'Bearer $newToken'},
        extra: {...request.extra, 'retried': true},
      );

      final response = await dio.fetch(retryOptions);
      _isRefreshing = false;

      return handler.resolve(response);
    } catch (_) {
      _isRefreshing = false;
      await _forceLogout();
      return handler.next(err);
    }
  }

  Future<void> _forceLogout() async {
    await storage.clear();
    sessionManager.loggedOut();
  }
}
