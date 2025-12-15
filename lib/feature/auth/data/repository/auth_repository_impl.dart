import 'package:hrms/feature/auth/data/data_sources/auth_api.dart';
import 'package:hrms/feature/auth/domain/entity/user_entity.dart';
import 'package:hrms/feature/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi api;

  AuthRepositoryImpl(this.api);

  @override
  Future<AuthEntity> login(String email, String password) async {
    final response = await api.login(email: email, password: password);

    return AuthEntity(
      token: response.token,
      userId: response.userId,
      email: response.email,
    );
  }
}
