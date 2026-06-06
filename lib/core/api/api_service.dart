import 'dart:async';

import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_exception.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:tabtaba/core/storage/local_storage_service.dart';
import 'package:tabtaba/features/auth/data/models/login_response.dart';
import 'package:tabtaba/features/auth/data/models/refresh_token_models.dart';

/// Singleton HTTP client — Tabtaba Backend API Documentation, Pages 1 & 29.
///
/// - Attaches `Authorization: Bearer <token>` on protected routes.
/// - Auto-refreshes via POST /api/Auth/refresh-token on 401 (RefreshTokenRequest).
/// - Surfaces [ApiException] for 400, 401, 403, 404, 409, 429, 500.
class ApiService {
  factory ApiService() => _instance;

  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
        receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
        sendTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
        contentType: Headers.jsonContentType,
        headers: const {'Accept': 'application/json'},
      ),
    );

    _dio.interceptors.add(
      QueuedInterceptorsWrapper(
        onRequest: _onRequest,
        onError: _onError,
      ),
    );
  }

  static final ApiService _instance = ApiService._internal();

  late final Dio _dio;
  final LocalStorageService _storageService = LocalStorageService();

  /// Isolated client — refresh must not recurse through the auth interceptor.
  final Dio _refreshDio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
      receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
      sendTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
      contentType: Headers.jsonContentType,
      headers: const {'Accept': 'application/json'},
    ),
  );

  Completer<bool>? _refreshCompleter;

  Dio get dio => _dio;

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!ApiConstants.isPublicRoute(options.path)) {
      final accessToken = await _storageService.getAccessToken();
      if (accessToken != null && accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
    }
    handler.next(options);
  }

  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = error.response?.statusCode;
    final isRefreshCall = error.requestOptions.path
        .toLowerCase()
        .contains(ApiConstants.refreshToken.toLowerCase());

    if (statusCode == 401 &&
        !isRefreshCall &&
        !ApiConstants.isPublicRoute(error.requestOptions.path)) {
      final refreshed = await _refreshToken();
      if (refreshed) {
        try {
          final accessToken = await _storageService.getAccessToken();
          final requestOptions = error.requestOptions;
          requestOptions.headers['Authorization'] = 'Bearer $accessToken';

          final response = await _dio.fetch<dynamic>(requestOptions);
          return handler.resolve(response);
        } on DioException catch (retryError) {
          return handler.reject(_wrapDioException(retryError));
        }
      }

      await _storageService.clearAll();
      return handler.reject(_wrapDioException(error));
    }

    handler.reject(_wrapDioException(error));
  }

  DioException _wrapDioException(DioException exception) {
    if (exception.error is ApiException) return exception;

    final apiException = ApiException.fromDioException(exception);
    return DioException(
      requestOptions: exception.requestOptions,
      response: exception.response,
      type: exception.type,
      error: apiException,
      message: apiException.displayMessage,
    );
  }

  /// POST /api/Auth/refresh-token (PDF Page 2)
  ///
  /// Request: RefreshTokenRequest { AccessToken, RefreshToken }
  /// Response: LoginResponse { Token, RefreshToken, Email, Role, ExpiresAt }
  Future<bool> _refreshToken() async {
    if (_refreshCompleter != null) return _refreshCompleter!.future;

    _refreshCompleter = Completer<bool>();
    try {
      final accessToken = await _storageService.getAccessToken();
      final refreshToken = await _storageService.getRefreshToken();

      if (accessToken == null ||
          accessToken.isEmpty ||
          refreshToken == null ||
          refreshToken.isEmpty) {
        _refreshCompleter!.complete(false);
        return false;
      }

      final request = RefreshTokenRequest(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );

      final response = await _refreshDio.post<Map<String, dynamic>>(
        ApiConstants.refreshToken,
        data: request.toJson(),
      );

      final loginResponse = LoginResponse.fromJson(response.data ?? {});
      if (!loginResponse.hasTokens) {
        _refreshCompleter!.complete(false);
        return false;
      }

      await _storageService.saveTokens(
        accessToken: loginResponse.token!,
        refreshToken: loginResponse.refreshToken!,
      );

      if (loginResponse.role != null && loginResponse.role!.isNotEmpty) {
        await _storageService.saveUserRole(loginResponse.role!);
      }

      _refreshCompleter!.complete(true);
      return true;
    } catch (_) {
      _refreshCompleter!.complete(false);
      return false;
    } finally {
      _refreshCompleter = null;
    }
  }

  Future<void> clearSession() => _storageService.clearAll();
}

ApiException? apiExceptionFrom(DioException exception) {
  final error = exception.error;
  return error is ApiException ? error : ApiException.fromDioException(exception);
}
