/// POST /api/Auth/forgot-password — ForgotPasswordRequest (PDF Page 15).
class ForgotPasswordRequest {
  const ForgotPasswordRequest({
    required this.email,
    required this.mobileNumber,
  });

  final String email;
  final String mobileNumber;

  Map<String, dynamic> toJson() => {
        'Email': email,
        'MobileNumber': mobileNumber,
      };
}
