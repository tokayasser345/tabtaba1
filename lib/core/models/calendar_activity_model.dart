class CalendarActivityModel {
  final String date;
  final String type;
  final String title;
  final int sessionId;

  CalendarActivityModel({
    required this.date,
    required this.type,
    required this.title,
    required this.sessionId,
  });

  factory CalendarActivityModel.fromJson(Map<String, dynamic> json) {
    return CalendarActivityModel(
      date: json['date'] ?? '',
      type: json['type'] ?? '',
      title: json['title'] ?? '',
      sessionId: json['sessionId'] ?? 0,
    );
  }
}
