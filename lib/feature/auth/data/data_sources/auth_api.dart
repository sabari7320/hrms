import 'package:dio/dio.dart';
import 'package:hrms/feature/auth/data/model/auth_reponse_model.dart';

class AuthApi {
  final Dio _dio;
  AuthApi(this._dio);

  Future<AuthResponseModel> login({
    required String email,
    required String password,
    required String propertyCode,
  }) async {
    final response = await _dio.post(
      '/login',
      data: {
        'email': email,
        'password': password,
        'property_code': propertyCode,
      },
    );

    return AuthResponseModel.fromJson(response.data['data']);
  }

  Future<String> refreshToken() async {
    try {
      final response = await _dio.get('/refresh-token');
      return response.data['token'] as String;
    } on DioException catch (e) {
      throw Exception("Failed to refresh token: ${e.message}");
    } catch (e) {
      throw Exception("Unexpected error during token refresh");
    }
  }
}
