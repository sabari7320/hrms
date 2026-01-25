import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage storage;
  static const _tokenKey = 'auth_token';

  SecureStorageService(this.storage);

  Future<void> saveToken(String token) =>
      storage.write(key: _tokenKey, value: token);

  Future<String?> getToken() => storage.read(key: _tokenKey);

  Future<void> clear() => storage.delete(key: _tokenKey);
}
