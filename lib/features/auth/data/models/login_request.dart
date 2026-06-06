/// POST /api/Auth/login — LoginRequest (PDF Page 18).
class LoginRequest {
  const LoginRequest({
    required this.email,
    required this.password,
    required this.agreeToTerms,
  });

  final String email;
  final String password;
  final bool agreeToTerms;

  Map<String, dynamic> toJson() => {
        'Email': email,
        'Password': password,
        'AgreeToTerms': agreeToTerms,
      };
}
