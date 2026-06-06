import 'login_response.dart';

/// POST /api/Auth/refresh-token — RefreshTokenRequest (PDF Page 19).
class RefreshTokenRequest {
  const RefreshTokenRequest({
    required this.accessToken,
    required this.refreshToken,
  });

  final String accessToken;
  final String refreshToken;

  Map<String, dynamic> toJson() => {
        'AccessToken': accessToken,
        'RefreshToken': refreshToken,
      };
}

/// Alias: refresh-token returns LoginResponse (PDF Page 2).
typedef RefreshTokenResponse = LoginResponse;
