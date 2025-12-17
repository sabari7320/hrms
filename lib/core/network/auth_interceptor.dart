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
  final List<_QueuedRequest> _queue = [];

  AuthInterceptor(this.dio, this.storage, this.authApi, this.sessionManager);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await storage.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Ignore non-401
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Prevent infinite loop
    if (err.requestOptions.extra['retried'] == true ||
        err.requestOptions.path.contains('/refresh-token')) {
      await storage.clear();
      sessionManager.forceLogout();
      return handler.next(err);
    }

    final completer = Completer<Response>();
    _queue.add(_QueuedRequest(_cloneRequest(err.requestOptions), completer));

    if (!_isRefreshing) {
      _isRefreshing = true;

      try {
        final oldToken = await storage.getToken();
        if (oldToken == null || oldToken.isEmpty) {
          throw Exception('No token to refresh');
        }

        final newToken = await authApi.refreshToken();
        await storage.saveToken(newToken);

        for (final q in _queue) {
          q.options
            ..headers['Authorization'] = 'Bearer $newToken'
            ..extra['retried'] = true;

          final response = await dio.fetch(q.options);
          q.completer.complete(response);
        }
      } catch (_) {
        await storage.clear();
        sessionManager.forceLogout();

        for (final q in _queue) {
          q.completer.completeError(err);
        }
      } finally {
        _queue.clear();
        _isRefreshing = false;
      }
    }

    try {
      handler.resolve(await completer.future);
    } catch (_) {
      handler.next(err);
    }
  }

  RequestOptions _cloneRequest(RequestOptions r) {
    return RequestOptions(
      path: r.path,
      method: r.method,
      data: r.data,
      baseUrl: r.baseUrl,
      headers: Map<String, dynamic>.from(r.headers),
      queryParameters: Map<String, dynamic>.from(r.queryParameters),
      extra: Map<String, dynamic>.from(r.extra),
      contentType: r.contentType,
      responseType: r.responseType,
      connectTimeout: r.connectTimeout,
      receiveTimeout: r.receiveTimeout,
      sendTimeout: r.sendTimeout,
    );
  }
}

class _QueuedRequest {
  final RequestOptions options;
  final Completer<Response> completer;
  _QueuedRequest(this.options, this.completer);
}
