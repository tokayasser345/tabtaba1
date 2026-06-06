/// POST /api/Auth/verify-otp — VerifyOtpRequest (PDF Page 28).
class VerifyOtpRequest {
  const VerifyOtpRequest({
    required this.email,
    required this.code,
  });

  final String email;
  final String code;

  Map<String, dynamic> toJson() => {
        'Email': email,
        'Code': code,
      };
}
