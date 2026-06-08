class MoodAnalyticsResponse {
  final String positiveVibePercentage;
  final List<MoodChartPoint> weeklyChart;

  MoodAnalyticsResponse({
    required this.positiveVibePercentage,
    required this.weeklyChart,
  });
}

class MoodChartPoint {
  final String label;
  final double value;
  final String mood;

  MoodChartPoint({
    required this.label,
    required this.value,
    required this.mood,
  });
}
