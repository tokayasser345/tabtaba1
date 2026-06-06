import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_exception.dart';

/// Standardized service-layer response map used across all API services.
typedef ServiceResult = Map<String, dynamic>;

ServiceResult apiSuccess({dynamic data, String? message}) => {
      'success': true,
      if (data != null) 'data': data,
      if (message != null) 'message': message,
    };

ServiceResult apiFailureFromDio(DioException exception) {
  final apiException = apiExceptionFrom(exception);
  if (apiException == null) {
    return {
      'success': false,
      'message': 'An unknown error occurred',
    };
  }
  return {
    'success': false,
    'message': apiException.displayMessage,
    'statusCode': apiException.statusCode,
    'errorCode': apiException.errorCode,
    'validationErrors': apiException.validationErrors,
    'is401': apiException.isUnauthorized,
    'is409': apiException.isConflict,
  };
}

/// Unwraps nested `data` envelopes returned by some endpoints.
dynamic unwrapData(dynamic raw) {
  if (raw is Map<String, dynamic> && raw.containsKey('data')) {
    return raw['data'];
  }
  return raw;
}
