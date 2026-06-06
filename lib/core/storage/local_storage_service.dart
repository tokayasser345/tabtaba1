import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Secure persistence for auth session — PDF Page 1 (store access + refresh tokens).
class LocalStorageService {
  LocalStorageService({FlutterSecureStorage? secureStorage})
      : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  static const String _accessTokenKey = 'ACCESS_TOKEN';
  static const String _refreshTokenKey = 'REFRESH_TOKEN';
  static const String _userRoleKey = 'USER_ROLE';
  static const String _profileDataKey = 'PROFILE_DATA';
  static const String _dashboardDataKey = 'DASHBOARD_DATA';

  final FlutterSecureStorage _secureStorage;

  /// Persists JWT pair from LoginResponse.Token / RefreshToken.
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      _secureStorage.write(key: _accessTokenKey, value: accessToken),
      _secureStorage.write(key: _refreshTokenKey, value: refreshToken),
    ]);
  }

  Future<String?> getAccessToken() => _secureStorage.read(key: _accessTokenKey);

  Future<String?> getRefreshToken() =>
      _secureStorage.read(key: _refreshTokenKey);

  /// Persists role from LoginResponse.Role / RegisterResponse.Role.
  Future<void> saveUserRole(String role) =>
      _secureStorage.write(key: _userRoleKey, value: role);

  Future<String?> getUserRole() => _secureStorage.read(key: _userRoleKey);

  Future<void> saveProfileData(String jsonString) =>
      _secureStorage.write(key: _profileDataKey, value: jsonString);
  Future<String?> getProfileData() => _secureStorage.read(key: _profileDataKey);

  Future<void> saveDashboardData(String jsonString) =>
      _secureStorage.write(key: _dashboardDataKey, value: jsonString);
  Future<String?> getDashboardData() => _secureStorage.read(key: _dashboardDataKey);

  Future<bool> hasValidSession() async {
    final accessToken = await getAccessToken();
    final refreshToken = await getRefreshToken();
    return accessToken != null &&
        accessToken.isNotEmpty &&
        refreshToken != null &&
        refreshToken.isNotEmpty;
  }

  Future<void> clearAll() async {
    await Future.wait([
      _secureStorage.delete(key: _accessTokenKey),
      _secureStorage.delete(key: _refreshTokenKey),
      _secureStorage.delete(key: _userRoleKey),
    ]);
  }
}
