class DashboardModel {
  final List<dynamic> upcomingSessions;
  final int totalSessions;
  final int currentStreak;
  final String moodTrend;

  DashboardModel({
    required this.upcomingSessions,
    required this.totalSessions,
    required this.currentStreak,
    required this.moodTrend,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      upcomingSessions: json['upcomingSessions'] ?? [],
      totalSessions: json['totalSessions'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      moodTrend: json['moodTrend'] ?? '',
    );
  }
}
