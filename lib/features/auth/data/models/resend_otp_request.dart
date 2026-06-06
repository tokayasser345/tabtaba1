/// POST /api/Auth/resend-otp — ResendOtpRequest (PDF Page 21).
class ResendOtpRequest {
  const ResendOtpRequest({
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
