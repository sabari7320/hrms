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
    print(response.statusCode);
    print("Auth API area");
    print(response.data);

    return AuthResponseModel.fromJson(response.data['data']);
  }

  Future<String> refreshToken() async {
    final response = await _dio.get(
      '/refresh-token',
      // data: {'token': oldToken},
    );

    return response.data['token'] as String;
  }
}
