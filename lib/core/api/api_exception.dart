import 'package:dio/dio.dart';

/// Centralized API error model — Tabtaba Backend API Documentation, Page 1.
///
/// Handles: 400 (Validation), 401 (Unauthorized), 403 (Forbidden),
/// 404 (Not Found), 409 (Conflict), 429 (Rate Limit), 500 (Server Error).
class ApiException implements Exception {
  const ApiException({
    required this.statusCode,
    required this.message,
    this.errorCode,
    this.validationErrors,
    this.rawData,
  });

  final int statusCode;
  final String message;

  /// Business error code (e.g. NO_SESSIONS, DOCTOR_MISMATCH on Create-Appointment).
  final String? errorCode;
  final Map<String, List<String>>? validationErrors;
  final dynamic rawData;

  static ApiException fromDioException(DioException exception) {
    final response = exception.response;
    final statusCode = response?.statusCode ?? 0;
    final data = response?.data;

    return ApiException(
      statusCode: statusCode,
      message: _messageForStatus(statusCode, data, exception),
      errorCode: _extractErrorCode(data),
      validationErrors: _parseValidationErrors(data),
      rawData: data,
    );
  }

  static String _messageForStatus(
    int statusCode,
    dynamic data,
    DioException exception,
  ) {
    final extracted = _extractMessage(data);
    if (extracted != null && extracted.isNotEmpty) return extracted;

    switch (statusCode) {
      case 400:
        return 'Invalid request. Please check your input and try again.';
      case 401:
        return 'Unauthorized. Please sign in again.';
      case 403:
        return 'Access denied. You do not have permission to perform this action.';
      case 404:
        return 'The requested resource was not found.';
      case 409:
        return 'A conflict occurred. This action could not be completed.';
      case 429:
        return 'Too many requests. Please wait a moment and try again.';
      case 500:
        return 'Server error. Please try again later.';
      default:
        if (exception.type == DioExceptionType.connectionTimeout ||
            exception.type == DioExceptionType.receiveTimeout ||
            exception.type == DioExceptionType.sendTimeout) {
          return 'Connection timed out. Please check your network and try again.';
        }
        if (exception.type == DioExceptionType.connectionError) {
          return 'Network error. Please check your internet connection.';
        }
        return 'An unexpected error occurred. Please try again.';
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data == null) return null;

    if (data is Map<String, dynamic>) {
      for (final key in ['message', 'Message', 'title', 'Title']) {
        final value = data[key];
        if (value is String && value.isNotEmpty) return value;
      }
    }

    if (data is String && data.isNotEmpty) return data;
    return null;
  }

  static String? _extractErrorCode(dynamic data) {
    if (data is! Map<String, dynamic>) return null;

    for (final key in ['errorCode', 'ErrorCode', 'code', 'Code']) {
      final value = data[key];
      if (value is String && value.isNotEmpty) return value;
    }
    return null;
  }

  static Map<String, List<String>>? _parseValidationErrors(dynamic data) {
    if (data is! Map<String, dynamic>) return null;

    final errors = data['errors'];
    if (errors is! Map) return null;

    final parsed = <String, List<String>>{};
    errors.forEach((key, value) {
      if (value is List) {
        parsed[key.toString()] =
            value.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
      } else if (value != null) {
        parsed[key.toString()] = [value.toString()];
      }
    });

    return parsed.isEmpty ? null : parsed;
  }

  String get displayMessage {
    if (validationErrors == null || validationErrors!.isEmpty) return message;

    final details = validationErrors!.entries
        .expand((entry) => entry.value)
        .where((value) => value.isNotEmpty)
        .join('\n');

    return details.isEmpty ? message : details;
  }

  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
  bool get isConflict => statusCode == 409;
  bool get isRateLimited => statusCode == 429;
  bool get isServerError => statusCode >= 500;
  bool get isNoSessions => errorCode == 'NO_SESSIONS';
  bool get isDoctorMismatch => errorCode == 'DOCTOR_MISMATCH';

  @override
  String toString() => 'ApiException($statusCode${errorCode != null ? ', $errorCode' : ''}): $message';
}
