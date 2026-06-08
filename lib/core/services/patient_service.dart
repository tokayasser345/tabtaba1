import 'dart:async';
import 'package:tabtaba/core/models/mood_analytics_response.dart';

class PatientService {
  Future<Map<String, dynamic>> getProfileDetails() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return {
      'success': true,
      'data': {
        'FullName': 'Jane Doe',
        'Email': 'jane.doe@example.com',
        'PhoneNumber': '+201234567890',
        'ProfileImageUrl': 'https://via.placeholder.com/150',
      },
    };
  }

  Future<Map<String, dynamic>> updateProfileFields({
    String? fullName,
    String? phoneNumber,
    String? email,
    String? profileImageUrl,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return {'success': true};
  }

  Future<Map<String, dynamic>> getMoodStats() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return {
      'success': true,
      'data': MoodAnalyticsResponse(
        positiveVibePercentage: '84',
        weeklyChart: [
          MoodChartPoint(label: 'Mon', value: 3, mood: 'HAPPY'),
          MoodChartPoint(label: 'Tue', value: 2, mood: 'NEUTRAL'),
          MoodChartPoint(label: 'Wed', value: 4, mood: 'HAPPY'),
          MoodChartPoint(label: 'Thu', value: 2, mood: 'SAD'),
          MoodChartPoint(label: 'Fri', value: 5, mood: 'HAPPY'),
          MoodChartPoint(label: 'Sat', value: 3, mood: 'NEUTRAL'),
          MoodChartPoint(label: 'Sun', value: 4, mood: 'HAPPY'),
        ],
      ),
    };
  }
}
