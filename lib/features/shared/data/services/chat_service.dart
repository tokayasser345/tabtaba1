import 'package:dio/dio.dart';
import 'package:tabtaba/core/api/api_response_helper.dart';
import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';

/// Chat & ChatBot API — PDF Page 2, Postman ChatBot folder.
class ChatService {
  ChatService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  static const String tabtabaSystemPrompt =
      'أنت طبطبة، مساعد نفسي رزين. رد بلهجة مصرية محترمة وساعد المستخدم بذكاء.';

  /// GET /api/Chat/conversations
  Future<ServiceResult> getConversations() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.conversations);
      return apiSuccess(data: unwrapData(response.data) ?? response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// GET /api/Chat/messages/{otherUserId}
  Future<ServiceResult> getMessages(String otherUserId) async {
    try {
      final response =
          await _apiService.dio.get('${ApiConstants.messages}/$otherUserId');
      return apiSuccess(data: unwrapData(response.data) ?? response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// POST /api/Chat/send — SendMessageRequest { ReceiverId, Content }
  Future<ServiceResult> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.chatSend,
        data: {'ReceiverId': receiverId, 'Content': content},
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }

  /// POST /api/ChatBot/Tabtaba Ai Assistent — Postman body with system prompt.
  Future<ServiceResult> askAiAssistant({required String userMessage}) async {
    try {
      final response = await _apiService.dio.post(
        ApiConstants.chatBotAi,
        data: {
          'model': 'deepseek/deepseek-chat-v3-0324:free',
          'messages': [
            {'role': 'system', 'content': tabtabaSystemPrompt},
            {'role': 'user', 'content': userMessage},
          ],
          'temperature': 0.7,
        },
        options: Options(
          sendTimeout: const Duration(seconds: 45),
          receiveTimeout: const Duration(seconds: 45),
        ),
      );
      return apiSuccess(data: response.data);
    } on DioException catch (e) {
      return apiFailureFromDio(e);
    }
  }
}
