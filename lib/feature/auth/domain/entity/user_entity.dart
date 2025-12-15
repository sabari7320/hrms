class AuthEntity {
  final String token;
  final String userId;
  final String email;

  const AuthEntity({
    required this.token,
    required this.userId,
    required this.email,
  });
}
