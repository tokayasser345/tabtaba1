/// POST /api/Auth/login & /refresh-token response — LoginResponse (PDF Page 18).
class LoginResponse {
  const LoginResponse({
    this.token,
    this.refreshToken,
    this.email,
    this.role,
    this.expiresAt,
  });

  /// PDF field: `Token` — stored locally as the Bearer access token.
  final String? token;
  final String? refreshToken;
  final String? email;
  final String? role;
  final DateTime? expiresAt;

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: _readString(json, const ['Token', 'token', 'accessToken', 'AccessToken']),
      refreshToken: _readString(json, const ['RefreshToken', 'refreshToken']),
      email: _readString(json, const ['Email', 'email']),
      role: _readString(json, const ['Role', 'role']),
      expiresAt: _parseDateTime(json['ExpiresAt'] ?? json['expiresAt']),
    );
  }

  static String? _readString(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value is String && value.isNotEmpty) return value;
    }
    return null;
  }

  static DateTime? _parseDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String && value.isNotEmpty) return DateTime.tryParse(value);
    return null;
  }

  bool get hasTokens =>
      token != null &&
      token!.isNotEmpty &&
      refreshToken != null &&
      refreshToken!.isNotEmpty;
}
