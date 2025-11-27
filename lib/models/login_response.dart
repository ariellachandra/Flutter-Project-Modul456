class LoginResponse {
  final bool status;
  final String token;
  final String userEmail;
  final int userId;

  LoginResponse({
    required this.status,
    required this.token,
    required this.userEmail,
    required this.userId,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'],
      token: json['data']['token'],
      userEmail: json['data']['user']['email'],
      userId: json['data']['user']['id'],
    );
  }
}
