/// GET /api/Patient/mood-stats — MoodAnalyticsResponse (PDF Page 18).
class MoodAnalyticsResponse {
  const MoodAnalyticsResponse({
    required this.positiveVibePercentage,
    required this.weeklyChart,
  });

  final String positiveVibePercentage;
  final List<WeeklyChartPoint> weeklyChart;

  factory MoodAnalyticsResponse.fromJson(Map<String, dynamic> json) {
    final chartRaw = json['WeeklyChart'] ?? json['weeklyChart'] ?? [];
    return MoodAnalyticsResponse(
      positiveVibePercentage: (json['PositiveVibePercentage'] ??
              json['positiveVibePercentage'] ??
              '0')
          .toString(),
      weeklyChart: chartRaw is List
          ? chartRaw
              .whereType<Map>()
              .map((e) => WeeklyChartPoint.fromJson(
                    Map<String, dynamic>.from(e),
                  ))
              .toList()
          : [],
    );
  }
}

class WeeklyChartPoint {
  const WeeklyChartPoint({
    required this.label,
    required this.value,
    this.mood,
  });

  final String label;
  final double value;
  final String? mood;

  factory WeeklyChartPoint.fromJson(Map<String, dynamic> json) {
    return WeeklyChartPoint(
      label: (json['Day'] ??
              json['day'] ??
              json['Label'] ??
              json['label'] ??
              '')
          .toString(),
      value: _toDouble(json['Value'] ?? json['value'] ?? json['Score'] ?? json['score']),
      mood: (json['Mood'] ?? json['mood'] ?? json['Status'] ?? json['status'])
          ?.toString(),
    );
  }

  static double _toDouble(dynamic v) {
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '') ?? 0;
  }
}
