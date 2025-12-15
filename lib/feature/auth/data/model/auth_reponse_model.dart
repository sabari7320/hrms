class AuthResponseModel {
  final String token;
  final String userId;
  final String email;

  AuthResponseModel({
    required this.token,
    required this.userId,
    required this.email,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'] as String,
      userId: json['user_id'] as String,
      email: json['email'] as String,
    );
  }
}
