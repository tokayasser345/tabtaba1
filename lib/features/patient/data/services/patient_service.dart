import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:tabtaba/core/storage/local_storage_service.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:tabtaba/features/patient/data/models/add_mood_log_command.dart';
import 'package:tabtaba/features/patient/data/models/calendar_month_result_dto.dart';
import 'package:tabtaba/features/patient/data/models/mood_analytics_response.dart';
import 'package:tabtaba/features/patient/data/models/patient_profile_response.dart';
import 'package:tabtaba/features/patient/data/models/update_user_profile_command.dart';
import 'package:tabtaba/features/patient/data/models/user_home_response.dart';

/// Patient API service — PDF Pages 4–5, Postman "Patient" folder.
class PatientService {
  PatientService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  /// GET /api/Patient/Patient-dashboard (PDF Page 4 & 28) + mood-stats in parallel.
  ///
  /// Returns ServiceResult with keys:
  ///   'data'      → UserHomeResponse
  ///   'moodStats' → MoodAnalyticsResponse (may be null)
  Future<ServiceResult> getDashboard() async {
    try {
      // Start BOTH requests before any await — true parallelism (PDF Page 4)
      final dashFuture = _apiService.dio.get(ApiConstants.patientDashboard);
      final moodFuture = _safeMoodFetch(); // returns null on any error

      final dashResponse = await dashFuture;
      final moodResponse = await moodFuture;

      // ── Dashboard parsing ────────────────────────────────────────────────
      if (dashResponse.statusCode != 200) {
        return _fallbackDashboard(
            'Failed to load dashboard (${dashResponse.statusCode})');
      }

      UserHomeResponse? dashboard;
      try {
        final raw = _deepUnwrap(dashResponse.data);
        debugPrint('[PatientService] dashboard raw: $raw');
        if (raw is Map<String, dynamic>) {
          await LocalStorageService().saveDashboardData(jsonEncode(raw));
          dashboard = UserHomeResponse.fromJson(raw);
        } else {
          return _fallbackDashboard(
              'Invalid dashboard format: ${raw.runtimeType}');
        }
      } catch (e, s) {
        debugPrint('[PatientService] dashboard parse error: $e\n$s');
        return _fallbackDashboard('Parsing error: $e');
      }

      // ── Mood-stats parsing (non-fatal — never blocks the dashboard) ────────
      MoodAnalyticsResponse? moodStats;
      if (moodResponse != null && moodResponse.statusCode == 200) {
        try {
          final raw = _deepUnwrap(moodResponse.data);
          if (raw is Map<String, dynamic>) {
            moodStats = MoodAnalyticsResponse.fromJson(raw);
          }
        } catch (_) {}
      }

      return {
        'success': true,
        'data': dashboard,
        'moodStats': moodStats,
      };
    } on DioException catch (e) {
      debugPrint('[PatientService] getDashboard DioException: ${e.message}');
      return _fallbackDashboard('Network error: ${e.message}');
    } catch (e) {
      debugPrint('[PatientService] getDashboard unexpected: $e');
      return _fallbackDashboard('Unexpected error: $e');
    }
  }

  /// Fetches mood-stats safely — returns null instead of throwing on any error.
  /// This allows it to be started in parallel without failing the dashboard.
  Future<Response<dynamic>?> _safeMoodFetch() async {
    try {
      return await _apiService.dio.get(ApiConstants.moodStats);
    } catch (_) {
      return null;
    }
  }

  /// Unwraps the common `{ data: {...} }` or `{ success, data: {...} }` envelope.
  /// Falls back to the root object if no 'data' key is found.
  dynamic _deepUnwrap(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      if (raw.containsKey('data') && raw['data'] != null) {
        final inner = raw['data'];
        // Some APIs double-wrap: { data: { data: {...} } }
        if (inner is Map<String, dynamic> && inner.containsKey('data')) {
          return inner['data'];
        }
        return inner;
      }
      // Root IS the object (no envelope)
      return raw;
    }
    return raw;
  }

  Future<ServiceResult> _fallbackDashboard(String message) async {
    try {
      final cached = await LocalStorageService().getDashboardData();
      if (cached != null) {
        final raw = jsonDecode(cached);
        return apiSuccess(data: UserHomeResponse.fromJson(raw));
      }
    } catch (_) {}
    return {'success': false, 'message': message};
  }

  /// POST /api/Patient/add-mood → AddMoodLogCommand { Status, Note }
  Future<ServiceResult> addMood({
    required String status,
    String note = '',
  }) async {
    try {
      final command = AddMoodLogCommand(status: status, note: note);
      final response = await _apiService.dio.post(
        ApiConstants.addMood,
        data: command.toJson(),
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// GET /api/Patient/mood-stats → MoodAnalyticsResponse
  Future<ServiceResult> getMoodStats() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.moodStats);
      try {
        final raw = unwrapData(response.data);
        if (raw is Map<String, dynamic>) {
          return apiSuccess(data: MoodAnalyticsResponse.fromJson(raw));
        }
        return apiSuccess(data: MoodAnalyticsResponse.fromJson({}));
      } catch (e) {
        return {'success': false, 'message': 'Parsing error: $e'};
      }
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// GET /api/Patient/calendar-month-activities?year=&month=
  Future<ServiceResult> getCalendarActivities(int year, int month) async {
    try {
      final response = await _apiService.dio.get(
        ApiConstants.calendarActivities,
        queryParameters: {'year': year, 'month': month},
      );
      final raw = unwrapData(response.data);
      if (raw is Map<String, dynamic>) {
        return apiSuccess(data: CalendarMonthResultDto.fromJson(raw));
      }
      if (raw is List) {
        return apiSuccess(
          data: CalendarMonthResultDto(
            days: raw
                .whereType<Map>()
                .map((e) => CalendarDayActivity.fromJson(
                      Map<String, dynamic>.from(e),
                    ))
                .toList(),
          ),
        );
      }
      return apiSuccess(data: const CalendarMonthResultDto(days: []));
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// GET /api/Patient/profile-details
  Future<ServiceResult> getProfileDetails() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.profileDetails);
      if (response.statusCode != 200) {
        return _fallbackProfile('Failed to load profile (${response.statusCode})');
      }
      try {
        final raw = unwrapData(response.data) ?? response.data;
        if (raw is Map<String, dynamic>) {
          await LocalStorageService().saveProfileData(jsonEncode(raw));
          return apiSuccess(data: PatientProfileResponse.fromJson(raw));
        }
        return _fallbackProfile('Invalid format');
      } catch (e) {
        return _fallbackProfile('Parsing error: $e');
      }
    } on DioException catch (e) {
      return _fallbackProfile('Network error: ${e.message}');
    }
  }

  Future<ServiceResult> _fallbackProfile(String message) async {
    try {
      final cached = await LocalStorageService().getProfileData();
      if (cached != null) {
        final raw = jsonDecode(cached);
        return apiSuccess(data: PatientProfileResponse.fromJson(raw));
      }
    } catch (_) {}
    return {'success': false, 'message': message};
  }

  /// PUT /api/Patient/update-profile → UpdateUserProfileCommand (PDF Page 27)
  Future<ServiceResult> updateProfile(UpdateUserProfileCommand command) async {
    try {
      final response = await _apiService.dio.put(
        ApiConstants.updateProfile,
        data: command.toJson(),
      );
      if (response.statusCode == 200) {
        return {
          'success': true,
          'data': response.data,
          'statusCode': 200,
        };
      }
      return {
        'success': false,
        'message': _extractMessage(response.data) ??
            'Failed to update profile (${response.statusCode})',
        'statusCode': response.statusCode,
      };
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  String? _extractMessage(dynamic data) {
    if (data is Map && data['message'] != null) {
      return data['message'].toString();
    }
    if (data is Map && data['Message'] != null) {
      return data['Message'].toString();
    }
    return null;
  }

  /// GET /api/Patient/favorites
  Future<ServiceResult> getFavorites() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.patientFavorites);
      return apiSuccess(data: unwrapData(response.data) ?? response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// Extracts patient int id from profile-details response.
  Future<int?> getPatientId() async {
    final result = await getProfileDetails();
    if (result['success'] != true) return null;
    final data = result['data'];
    if (data is PatientProfileResponse) {
      // Id may still be in raw response — fetch again if needed
    }
    // Fallback: re-fetch raw for id field not in model
    try {
      final response = await _apiService.dio.get(ApiConstants.profileDetails);
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is! Map) return null;
      final id = raw['Id'] ?? raw['id'] ?? raw['PatientId'] ?? raw['patientId'];
      if (id is int) return id;
      return int.tryParse(id?.toString() ?? '');
    } catch (_) {
      return null;
    }
  }
}
