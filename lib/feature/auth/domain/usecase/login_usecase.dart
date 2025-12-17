import 'package:hrms/feature/auth/domain/entity/user_entity.dart';

import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<AuthEntity> call(String email, String password, String propertyCode) {
    print("Login usecases area");

    return repository.login(email, password, propertyCode);
  }
}
