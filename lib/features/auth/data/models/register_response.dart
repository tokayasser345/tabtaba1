/// POST /api/Auth/register/* response — RegisterResponse (PDF Page 20).
class RegisterResponse {
  const RegisterResponse({
    this.email,
    this.role,
    this.message,
    this.accessToken,
    this.refreshToken,
    this.therapistGuid,
  });

  final String? email;
  final String? role;
  final String? message;
  final String? accessToken;
  final String? refreshToken;
  final String? therapistGuid;

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      email: _read(json, const ['Email', 'email']),
      role: _read(json, const ['Role', 'role']),
      message: _read(json, const ['Message', 'message']),
      accessToken: _read(json, const ['AccessToken', 'accessToken', 'Token', 'token']),
      refreshToken: _read(json, const ['RefreshToken', 'refreshToken']),
      therapistGuid: _read(json, const ['TherapistGuid', 'therapistGuid']),
    );
  }

  static String? _read(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value == null) continue;
      final asString = value.toString();
      if (asString.isNotEmpty) return asString;
    }
    return null;
  }

  bool get hasTokens =>
      accessToken != null &&
      accessToken!.isNotEmpty &&
      refreshToken != null &&
      refreshToken!.isNotEmpty;
}
