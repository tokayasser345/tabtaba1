import 'dart:async';

class SettingsService {
  Future<Map<String, dynamic>> getSettings() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'success': true,
      'data': {
        'isPrivate': false,
        'allowDataSharing': true,
      },
    };
  }

  Future<Map<String, dynamic>> updatePrivacySettings(Map<String, bool> updates) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {'success': true};
  }
}
