import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:tabtaba/core/storage/local_storage_service.dart';

/// Authentication service — Strictly based on Tabtaba Backend API Documentation (Pages 18–20).
class AuthService {
  AuthService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;
  final LocalStorageService _storageService = LocalStorageService();

  /// POST /api/Auth/login (PDF Page 18)
  /// Body: { Email, Password, AgreeToTerms }
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    required bool agreeToTerms,
  }) async {
    try {
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.login,
        data: {
          'Email': email,
          'Password': password,
          'AgreeToTerms': agreeToTerms,
        },
      );

      final data = response.data;
      if (data != null) {
        final token = data['token'] ?? data['Token'];
        final refreshToken = data['refreshToken'] ?? data['RefreshToken'];
        if (token != null && refreshToken != null) {
          await _storageService.saveTokens(accessToken: token, refreshToken: refreshToken);
        }
        final role = data['role'] ?? data['Role'];
        if (role != null) {
          await _storageService.saveUserRole(role);
        }
      }

      return apiSuccess(data: data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// POST /api/Auth/register/patient (PDF Page 19)
  /// Body: { FullName, L_Name, Email, Phone, Password, Gender, DateOfBirth, MaritalStatus }
  /// Requirements: PascalCase fields.
  Future<Map<String, dynamic>> registerPatient({
    required String fullName,
    required String lName,
    required String email,
    required String phone,
    required String password,
    required String gender,
    required String dateOfBirth,
    required String maritalStatus,
  }) async {
    try {
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.registerPatient,
        data: {
          'FullName': fullName,
          'L_Name': lName,
          'Email': email,
          'Phone': phone,
          'Password': password,
          'Gender': gender,
          'DateOfBirth': dateOfBirth,
          'MaritalStatus': maritalStatus,
        },
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// POST /api/Auth/register/therapist (PDF Page 20)
  /// Body: { fullName, l_Name, email, phone, password, gender, specialization, yearsOfExperience, licenseNumber }
  /// Requirements: camelCase fields.
  Future<Map<String, dynamic>> registerTherapist({
    required String fullName,
    required String lName,
    required String email,
    required String phone,
    required String password,
    required String gender,
    required String specialization,
    required int yearsOfExperience,
    required String licenseNumber,
  }) async {
    try {
      final response = await _apiService.dio.post<Map<String, dynamic>>(
        ApiConstants.registerTherapist,
        data: {
          'fullName': fullName,
          'l_Name': lName,
          'email': email,
          'phone': phone,
          'password': password,
          'gender': gender,
          'specialization': specialization,
          'yearsOfExperience': yearsOfExperience,
          'licenseNumber': licenseNumber,
        },
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// POST /api/Auth/select-role (PDF Page 18)
  Future<Map<String, dynamic>> selectRole(String role) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.selectRole,
        data: {'Role': role},
      );
      await _storageService.saveUserRole(role);
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// Forgot Password flow (PDF Page 21)
  Future<Map<String, dynamic>> forgotPassword({required String email, required String mobileNumber}) async {
    try {
      final response = await _apiService.dio.post(ApiConstants.forgotPassword, data: {'Email': email, 'MobileNumber': mobileNumber});
      return apiSuccess(data: response.data);
    } on DioException catch (e) { return apiFailureFromDio(e); }
  }

  Future<Map<String, dynamic>> verifyOtp({required String email, required String code}) async {
    try {
      final response = await _apiService.dio.post(ApiConstants.verifyOtp, data: {'Email': email, 'Code': code});
      return apiSuccess(data: response.data);
    } on DioException catch (e) { return apiFailureFromDio(e); }
  }

  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String resetToken,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final response = await _apiService.dio.post(ApiConstants.resetPassword, data: {
        'Email': email,
        'ResetToken': resetToken,
        'NewPassword': newPassword,
        'ConfirmPassword': confirmPassword,
      });
      return apiSuccess(data: response.data);
    } on DioException catch (e) { return apiFailureFromDio(e); }
  }

  Future<void> logout() async {
    try {
      await _apiService.dio.post(ApiConstants.logout);
    } finally {
      await _storageService.clearAll();
    }
  }

  Future<bool> isLoggedIn() => _storageService.hasValidSession();

  Future<String?> getUserRole() => _storageService.getUserRole();

  /// App launch: skip Welcome/Login when tokens + Role are already known.
  Future<String> resolveStartupRoute() async {
    final hasSession = await isLoggedIn();
    if (!hasSession) return '/welcome';

    final role = await getUserRole();
    if (role == 'Patient') return '/patient-tabs';
    if (role == 'Therapist') return '/therapist-tabs';

    return '/welcome';
  }
}
