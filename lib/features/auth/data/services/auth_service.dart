import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:tabtaba/core/routes/app_routes.dart';
import 'package:tabtaba/core/routes/auth_router.dart';
import 'package:tabtaba/core/storage/local_storage_service.dart';
import 'package:tabtaba/features/auth/data/models/forgot_password_request.dart';
import 'package:tabtaba/features/auth/data/models/login_request.dart';
import 'package:tabtaba/features/auth/data/models/login_response.dart';
import 'package:tabtaba/features/auth/data/models/register_patient_request.dart';
import 'package:tabtaba/features/auth/data/models/register_response.dart';
import 'package:tabtaba/features/auth/data/models/register_therapist_request.dart';
import 'package:tabtaba/features/auth/data/models/resend_otp_request.dart';
import 'package:tabtaba/features/auth/data/models/reset_password_request.dart';
import 'package:tabtaba/features/auth/data/models/select_role_request.dart';
import 'package:tabtaba/features/auth/data/models/verify_otp_request.dart';

/// Authentication service — Tabtaba Backend API Documentation, Pages 1–2 & 18–23.
class AuthService {
  AuthService({
    ApiService? apiService,
    LocalStorageService? storageService,
  })  : _apiService = apiService ?? ApiService(),
        _storageService = storageService ?? LocalStorageService();

  final ApiService _apiService;
  final LocalStorageService _storageService;

  /// POST /api/Auth/login (PDF Page 1)
  ///
  /// Request: LoginRequest { Email, Password, AgreeToTerms }
  /// Response: LoginResponse { Token, RefreshToken, Email, Role, ExpiresAt }
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    required bool agreeToTerms,
  }) async {
    try {
      final request = LoginRequest(
        email: email,
        password: password,
        agreeToTerms: agreeToTerms,
      );

      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.login,
        data: request.toJson(),
      );

      // PDF Page 18 — LoginResponse { Token, RefreshToken, Email, Role, ExpiresAt }
      final loginResponse = LoginResponse.fromJson(response.data ?? {});
      await _persistLoginResponse(loginResponse);

      final role = loginResponse.role ?? await _storageService.getUserRole();

      return {
        'success': true,
        'data': response.data,
        'loginResponse': loginResponse,
        'role': role,
        'route': AuthRouter.routeForRole(role),
      };
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  /// POST /api/Auth/register/patient (PDF Page 2)
  ///
  /// Request: RegisterPatientRequest (PDF Page 19–20).
  Future<Map<String, dynamic>> registerPatient(
    RegisterPatientRequest request,
  ) async {
    return _register(
      endpoint: ApiConstants.registerPatient,
      body: request.toJson(),
    );
  }

  /// POST /api/Auth/register/therapist (PDF Page 2)
  ///
  /// Request: RegisterTherapistRequest (PDF Page 20–21).
  Future<Map<String, dynamic>> registerTherapist(
    RegisterTherapistRequest request,
  ) async {
    return _register(
      endpoint: ApiConstants.registerTherapist,
      body: request.toJson(),
    );
  }

  /// POST /api/Auth/select-role (PDF Page 2) — Public.
  ///
  /// Request: SelectRoleRequest { Role }
  Future<Map<String, dynamic>> selectRole({required String role}) async {
    try {
      final request = SelectRoleRequest(role: role);
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.selectRole,
        data: request.toJson(),
      );
      await _storageService.saveUserRole(role);
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  /// POST /api/Auth/forgot-password (PDF Page 2)
  ///
  /// Request: ForgotPasswordRequest { Email, MobileNumber }
  Future<Map<String, dynamic>> forgotPassword({
    required String email,
    required String mobileNumber,
  }) async {
    try {
      final request = ForgotPasswordRequest(
        email: email,
        mobileNumber: mobileNumber,
      );
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.forgotPassword,
        data: request.toJson(),
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  /// POST /api/Auth/verify-otp (PDF Page 2)
  ///
  /// Request: VerifyOtpRequest { Email, Code }
  /// Response includes resetToken for reset-password flow.
  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String code,
  }) async {
    try {
      final request = VerifyOtpRequest(email: email, code: code);
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.verifyOtp,
        data: request.toJson(),
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  /// POST /api/Auth/resend-otp (PDF Page 2)
  ///
  /// Request: ResendOtpRequest { Email, MobileNumber }
  Future<Map<String, dynamic>> resendOtp({
    required String email,
    required String mobileNumber,
  }) async {
    try {
      final request = ResendOtpRequest(
        email: email,
        mobileNumber: mobileNumber,
      );
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.resendOtp,
        data: request.toJson(),
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  /// POST /api/Auth/reset-password (PDF Page 2)
  ///
  /// Request: ResetPasswordRequest { Email, ResetToken, NewPassword, ConfirmPassword }
  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String resetToken,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final request = ResetPasswordRequest(
        email: email,
        resetToken: resetToken,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.resetPassword,
        data: request.toJson(),
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  /// POST /api/Auth/logout (PDF Page 2) — Bearer token required.
  Future<Map<String, dynamic>> logout() async {
    try {
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.logout,
      );
      await _apiService.clearSession();
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      await _apiService.clearSession();
      return _failureMap(e);
    }
  }

  Future<bool> isLoggedIn() => _storageService.hasValidSession();

  Future<String?> getUserRole() => _storageService.getUserRole();

  /// App launch: skip Welcome/Login when tokens + Role are already known.
  ///
  /// 1. No session → [AppRoutes.welcome]
  /// 2. Session + Role → patient/therapist dashboard
  /// 3. Session, missing Role → GET /api/Profile/me then route
  Future<String> resolveStartupRoute() async {
    final hasSession = await isLoggedIn();
    if (!hasSession) return AppRoutes.welcome;

    var role = await getUserRole();
    if (AuthRouter.requiresRoleSelection(role)) {
      role = await fetchAndSaveRoleFromProfile();
    }

    return AuthRouter.routeForRole(role);
  }

  /// GET /api/Profile/me (PDF Page 5) — lightweight role recovery on cold start.
  Future<String?> fetchAndSaveRoleFromProfile() async {
    try {
      final response = await _apiService.dio.get<Map<String, dynamic>>(
        ApiConstants.profileMe,
      );
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is! Map<String, dynamic>) return null;

      final role = _extractRole(raw);
      if (role != null && role.isNotEmpty) {
        await _storageService.saveUserRole(role);
        return role;
      }
    } catch (_) {}
    return null;
  }

  String? _extractRole(Map<String, dynamic> data) {
    for (final key in ['Role', 'role', 'userRole', 'UserRole']) {
      final value = data[key];
      if (value is String && value.isNotEmpty) return value;
    }
    return null;
  }

  Future<Map<String, dynamic>> _register({
    required String endpoint,
    required Map<String, dynamic> body,
  }) async {
    try {
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        endpoint,
        data: body,
      );

      final registerResponse = RegisterResponse.fromJson(response.data ?? {});

      if (registerResponse.hasTokens) {
        await _storageService.saveTokens(
          accessToken: registerResponse.accessToken!,
          refreshToken: registerResponse.refreshToken!,
        );
      }
      if (registerResponse.role != null && registerResponse.role!.isNotEmpty) {
        await _storageService.saveUserRole(registerResponse.role!);
      }

      return {
        'success': true,
        'data': response.data,
        'registerResponse': registerResponse,
      };
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  /// Persists Token, RefreshToken, and Role from LoginResponse (PDF Page 18).
  Future<void> _persistLoginResponse(LoginResponse response) async {
    if (response.hasTokens) {
      await _storageService.saveTokens(
        accessToken: response.token!,
        refreshToken: response.refreshToken!,
      );
    }
    // Role drives smart routing — always persist when the API returns it.
    if (response.role != null && response.role!.isNotEmpty) {
      await _storageService.saveUserRole(response.role!);
    }
  }

  Map<String, dynamic> _failureMap(DioException exception) {
    final apiException = apiExceptionFrom(exception)!;
    return {
      'success': false,
      'message': apiException.displayMessage,
      'statusCode': apiException.statusCode,
      'errorCode': apiException.errorCode,
      'validationErrors': apiException.validationErrors,
      'is401': apiException.isUnauthorized,
    };
  }
}
