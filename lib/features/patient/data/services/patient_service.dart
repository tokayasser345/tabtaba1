import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:tabtaba/features/patient/data/models/add_mood_log_command.dart';
import 'package:tabtaba/features/patient/data/models/calendar_month_result_dto.dart';
import 'package:tabtaba/features/patient/data/models/mood_analytics_response.dart';
import 'package:tabtaba/features/patient/data/models/update_user_profile_command.dart';
import 'package:tabtaba/features/patient/data/models/user_home_response.dart';

/// Patient API service — PDF Pages 4–5, Postman "Patient" folder.
class PatientService {
  PatientService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  /// GET /api/Patient/Patient-dashboard → UserHomeResponse
  Future<ServiceResult> getDashboard() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.patientDashboard);
      final raw = unwrapData(response.data);
      if (raw is Map<String, dynamic>) {
        return apiSuccess(data: UserHomeResponse.fromJson(raw));
      }
      return apiSuccess(data: UserHomeResponse.fromJson({}));
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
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
      final raw = unwrapData(response.data);
      if (raw is Map<String, dynamic>) {
        return apiSuccess(data: MoodAnalyticsResponse.fromJson(raw));
      }
      return apiSuccess(data: MoodAnalyticsResponse.fromJson({}));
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
      return apiSuccess(data: unwrapData(response.data) ?? response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// PUT /api/Patient/update-profile → UpdateUserProfileCommand
  Future<ServiceResult> updateProfile(UpdateUserProfileCommand command) async {
    try {
      final response = await _apiService.dio.put(
        ApiConstants.updateProfile,
        data: command.toJson(),
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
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
    if (data is! Map) return null;
    final id = data['Id'] ?? data['id'] ?? data['PatientId'] ?? data['patientId'];
    if (id is int) return id;
    return int.tryParse(id?.toString() ?? '');
  }
}
