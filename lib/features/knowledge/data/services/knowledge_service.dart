import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';

/// Knowledge Library service — Tabtaba Backend API Documentation, Page 4.
class KnowledgeService {
  KnowledgeService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  /// GET /api/Knowledge (PDF Page 4)
  /// Query: { ContentType, Category, PageNumber, PageSize }
  Future<Map<String, dynamic>> getKnowledgeLibrary({
    String? contentType,
    String? category,
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await _apiService.dio.get<Map<String, dynamic>>(
        ApiConstants.knowledge,
        queryParameters: {
          'PageNumber': pageNumber,
          'PageSize': pageSize,
          if (contentType != null) 'ContentType': contentType,
          if (category != null) 'Category': category,
        },
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return _failureMap(e);
    }
  }

  Future<KnowledgeItemModel?> getVideoDetails(int id) async {
    try {
      final response = await _apiService.dio.get('${ApiConstants.knowledge}/$id');
      if (response.statusCode == 200 && response.data != null) {
        return KnowledgeItemModel.fromJson(response.data);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// POST /api/Knowledge/{id}/bookmark (PDF Page 4)
  Future<bool> toggleBookmark(int id) async {
    try {
      final response = await _apiService.dio.post(
        '${ApiConstants.knowledge}/$id/bookmark',
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// POST /api/Knowledge/{id}/like (PDF Page 4)
  Future<bool> toggleLike(int id) async {
    try {
      final response = await _apiService.dio.post(
        '${ApiConstants.knowledge}/$id/like',
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// POST /api/Knowledge/{id}/increment-views (PDF Page 4)
  Future<void> incrementViews(int id) async {
    try {
      await _apiService.dio.post(
        '${ApiConstants.knowledge}/$id/increment-views',
      );
    } catch (_) {}
  }

  Map<String, dynamic> _failureMap(DioException exception) {
    final apiException = apiExceptionFrom(exception)!;
    return {
      'success': false,
      'message': apiException.displayMessage,
      'statusCode': apiException.statusCode,
      'errorCode': apiException.errorCode,
    };
  }
}
