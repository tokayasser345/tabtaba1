import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:tabtaba/features/i_need_support/data/models/available_slot_model.dart';
import 'package:tabtaba/features/i_need_support/data/models/create_appointment_command.dart';
import 'package:tabtaba/features/i_need_support/data/models/therapist_profile_model.dart';

/// Sessions & booking API — PDF Pages 5–6, Postman "Sessions" folder.
class SessionService {
  SessionService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  /// GET /api/Doctor — GetDoctorsQuery
  Future<List<Therapist>> getDoctors({
    String? specialization,
    String? diagnosis,
    double? minRate,
  }) async {
    try {
      final response = await _apiService.dio.get(
        ApiConstants.getDoctors,
        queryParameters: {
          'Specialization': specialization,
          'Diagnosis': diagnosis,
          'MinRate': minRate,
        }..removeWhere((_, v) => v == null),
      );
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is List) {
        return raw
            .whereType<Map>()
            .map((e) => Therapist.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  /// GET /api/Sessions/profile-Therapist/{id} → PatientSideTherapistProfileResponse
  Future<TherapistProfileModel?> getTherapistProfile(String id) async {
    try {
      final response = await _apiService.dio.get(
        '${ApiConstants.therapistProfile}/$id',
      );
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is Map<String, dynamic>) {
        return TherapistProfileModel.fromJson(raw);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// GET /api/Schedules/available-slots → AvailableSlotsResponse
  Future<AvailableSlotsResponse?> getAvailableSlots({
    required String therapistGuid,
    required int doctorIntId,
    required String date,
  }) async {
    try {
      final response = await _apiService.dio.get(
        ApiConstants.availableSlots,
        queryParameters: {
          'therapistGuid': therapistGuid,
          'doctorIntId': doctorIntId,
          'date': date,
        },
      );
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is Map<String, dynamic>) {
        return AvailableSlotsResponse.fromJson(raw);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// POST /api/Sessions/Create-Appointment — handles NO_SESSIONS & DOCTOR_MISMATCH.
  Future<ServiceResult> createAppointment(CreateAppointmentCommand command) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.createAppointment,
        data: command.toJson(),
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      final failure = apiFailureFromDio(e);
      final code = failure['errorCode'] as String?;
      if (code == ApiConstants.errorCodeNoSessions) {
        failure['message'] =
            'You have no remaining sessions. Please purchase a plan first.';
      } else if (code == ApiConstants.errorCodeDoctorMismatch) {
        failure['message'] =
            'This doctor does not match your subscription. Please choose another therapist.';
      }
      return failure;
    }
  }

  /// POST /api/Sessions/submit-feedback — SubmitReviewCommand
  Future<ServiceResult> submitFeedback({
    required int appointmentId,
    required int ratingScore,
    String reviewText = '',
    String patientComment = '',
  }) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.submitFeedback,
        data: {
          'AppointmentId': appointmentId,
          'RatingScore': ratingScore,
          'ReviewText': reviewText,
          'PatientComment': patientComment,
        },
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// GET /api/Sessions/Get-Sessions → SessionTrackResponse
  Future<ServiceResult> getSessions() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.getSessions);
      return apiSuccess(data: unwrapData(response.data) ?? response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }
}
