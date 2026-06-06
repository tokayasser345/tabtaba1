import 'package:dio/dio.dart';

/// Centralized API Exception Handler — strictly handles PDF-defined error codes.
class ApiException implements Exception {
  final String displayMessage;
  final int? statusCode;
  final String? errorCode;
  final Map<String, dynamic>? validationErrors;
  final bool isUnauthorized;
  final bool isConflict;

  ApiException({
    required this.displayMessage,
    this.statusCode,
    this.errorCode,
    this.validationErrors,
    this.isUnauthorized = false,
    this.isConflict = false,
  });

  factory ApiException.fromDioException(DioException dioException) {
    final response = dioException.response;

    if (response != null) {
      final data = response.data;
      String message = 'An unexpected error occurred';
      String? errorCode;
      Map<String, dynamic>? errors;

      if (data is Map<String, dynamic>) {
        message = data['message'] ?? data['Message'] ?? message;
        errorCode = data['errorCode'] ?? data['ErrorCode'];
        errors = data['errors'] ?? data['Errors'];
      }

      return ApiException(
        displayMessage: message,
        statusCode: response.statusCode,
        errorCode: errorCode,
        validationErrors: errors,
        isUnauthorized: response.statusCode == 401,
        isConflict: response.statusCode == 409,
      );
    }

    // Handle connection issues
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
            displayMessage: 'Connection timed out. Please check your internet.');
      case DioExceptionType.connectionError:
        return ApiException(
            displayMessage: 'Cannot connect to server. Ensure you are online.');
      default:
        return ApiException(
            displayMessage: 'Network error: ${dioException.message}');
    }
  }

  @override
  String toString() => displayMessage;
}

ApiException? apiExceptionFrom(DioException dioException) =>
    ApiException.fromDioException(dioException);
