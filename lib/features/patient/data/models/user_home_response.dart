/// GET /api/Patient/Patient-dashboard — UserHomeResponse (PDF Page 27–28).
class UserHomeResponse {
  const UserHomeResponse({
    required this.currentStatus,
    required this.streakDays,
    required this.meditationMins,
    required this.meditationIncreaseRate,
    required this.activitiesDone,
    required this.topActivity,
    required this.moodAverage,
    required this.totalMoodEntries,
  });

  final String currentStatus;
  final int streakDays;
  final int meditationMins;
  final String meditationIncreaseRate;
  final int activitiesDone;
  final String topActivity;
  final double moodAverage;
  final int totalMoodEntries;

  factory UserHomeResponse.fromJson(Map<String, dynamic> json) {
    return UserHomeResponse(
      currentStatus: _str(json, 'CurrentStatus', 'currentStatus'),
      streakDays: _int(json, 'StreakDays', 'streakDays'),
      meditationMins: _int(json, 'MeditationMins', 'meditationMins'),
      meditationIncreaseRate:
          _str(json, 'MeditationIncreaseRate', 'meditationIncreaseRate'),
      activitiesDone: _int(json, 'ActivitiesDone', 'activitiesDone'),
      topActivity: _str(json, 'TopActivity', 'topActivity'),
      moodAverage: _dbl(json, 'MoodAverage', 'moodAverage'),
      totalMoodEntries: _int(json, 'TotalMoodEntries', 'totalMoodEntries'),
    );
  }

  static String _str(Map<String, dynamic> j, String a, String b) =>
      (j[a] ?? j[b] ?? '').toString();

  static int _int(Map<String, dynamic> j, String a, String b) {
    final v = j[a] ?? j[b];
    if (v is int) return v;
    return int.tryParse(v?.toString() ?? '') ?? 0;
  }

  static double _dbl(Map<String, dynamic> j, String a, String b) {
    final v = j[a] ?? j[b];
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '') ?? 0;
  }

  /// True when the API returned an empty/default dashboard payload.
  bool get isEffectivelyEmpty =>
      currentStatus.isEmpty &&
      streakDays == 0 &&
      meditationMins == 0 &&
      meditationIncreaseRate.isEmpty &&
      activitiesDone == 0 &&
      topActivity.isEmpty &&
      moodAverage == 0 &&
      totalMoodEntries == 0;
}
