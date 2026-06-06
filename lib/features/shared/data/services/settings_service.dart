import 'package:tabtaba/core/api/api_service.dart';
import 'package:tabtaba/core/constants/api_constants.dart';
import 'package:dio/dio.dart';

class SettingsService {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> getSettings() async {
    try {
      final response = await _apiService.dio.get(ApiConstants.getSettings);
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }

  Future<Map<String, dynamic>> updateSettings(Map<String, dynamic> data) async {
    try {
      final response = await _apiService.dio.put(
        ApiConstants.updateSettings,
        data: data,
      );
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }

  Future<Map<String, dynamic>> updatePrivacySettings(Map<String, dynamic> data) async {
    try {
      final response = await _apiService.dio.put(
        ApiConstants.privacySettings,
        data: data,
      );
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }

  Future<Map<String, dynamic>> updateNotificationSettings(Map<String, dynamic> data) async {
    try {
      final response = await _apiService.dio.put(
        ApiConstants.updateNotifications,
        data: data,
      );
      return {'success': response.statusCode == 200, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': e.message};
    }
  }
}
