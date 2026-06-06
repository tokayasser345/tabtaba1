/// POST /api/Auth/reset-password — ResetPasswordRequest (PDF Page 21).
class ResetPasswordRequest {
  const ResetPasswordRequest({
    required this.email,
    required this.resetToken,
    required this.newPassword,
    required this.confirmPassword,
  });

  final String email;
  final String resetToken;
  final String newPassword;
  final String confirmPassword;

  Map<String, dynamic> toJson() => {
        'Email': email,
        'ResetToken': resetToken,
        'NewPassword': newPassword,
        'ConfirmPassword': confirmPassword,
      };
}
