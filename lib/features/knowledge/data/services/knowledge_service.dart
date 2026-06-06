import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import '../models/knowledge_item_model.dart';
import '../models/knowledge_library_response.dart';

/// Knowledge Library API — PDF Page 4, Postman "Knowledge" folder.
class KnowledgeService {
  KnowledgeService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  /// GET /api/Knowledge?pageNumber=&pageSize=&contentType=&category=
  Future<ServiceResult> getKnowledgeLibrary({
    String? contentType,
    String? category,
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await _apiService.dio.get(
        ApiConstants.knowledge,
        queryParameters: {
          'pageNumber': pageNumber,
          'pageSize': pageSize,
          if (contentType != null) 'contentType': contentType,
          if (category != null) 'category': category,
        },
      );
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is Map<String, dynamic>) {
        return apiSuccess(data: KnowledgeLibraryResponse.fromJson(raw));
      }
      return apiSuccess(
        data: const KnowledgeLibraryResponse(
          knowledgeItems: [],
          totalCount: 0,
          pageNumber: 1,
          pageSize: 10,
          totalPages: 0,
        ),
      );
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// GET /api/Knowledge/{id} → KnowledgeDetailsDTO
  Future<KnowledgeItemModel?> getDetails(int id) => getVideoDetails(id);

  Future<KnowledgeItemModel?> getVideoDetails(int id) async {
    try {
      final response = await _apiService.dio.get('${ApiConstants.knowledge}/$id');
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is Map<String, dynamic>) {
        return KnowledgeItemModel.fromJson(raw);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// POST /api/Knowledge/{id}/bookmark
  Future<bool> toggleBookmark(int id) async {
    try {
      final response =
          await _apiService.dio.post('${ApiConstants.knowledge}/$id/bookmark');
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// POST /api/Knowledge/{id}/like
  Future<bool> toggleLike(int id) async {
    try {
      final response =
          await _apiService.dio.post('${ApiConstants.knowledge}/$id/like');
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// POST /api/Knowledge/{id}/increment-views — silent, fire-and-forget.
  Future<void> incrementViews(int id) async {
    try {
      await _apiService.dio.post(
        '${ApiConstants.knowledge}/$id/increment-views',
      );
    } catch (_) {}
  }

  /// GET /api/Knowledge/saved
  Future<ServiceResult> getSavedContent({
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await _apiService.dio.get(
        ApiConstants.knowledgeSaved,
        queryParameters: {'pageNumber': pageNumber, 'pageSize': pageSize},
      );
      final raw = unwrapData(response.data) ?? response.data;
      if (raw is Map<String, dynamic>) {
        return apiSuccess(data: KnowledgeLibraryResponse.fromJson(raw));
      }
      return apiSuccess(
        data: const KnowledgeLibraryResponse(
          knowledgeItems: [],
          totalCount: 0,
          pageNumber: 1,
          pageSize: 10,
          totalPages: 0,
        ),
      );
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }
}
