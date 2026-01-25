import 'package:hrms/feature/auth/domain/entity/user_entity.dart';

abstract class AuthRepository {
  Future<AuthEntity> login(String email, String password, String propertyCode);
}
