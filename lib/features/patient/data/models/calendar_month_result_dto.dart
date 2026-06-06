/// GET /api/Patient/calendar-month-activities — CalendarMonthResultDTO (PDF Page 10).
class CalendarMonthResultDto {
  const CalendarMonthResultDto({required this.days});

  final List<CalendarDayActivity> days;

  factory CalendarMonthResultDto.fromJson(Map<String, dynamic> json) {
    final daysRaw = json['Days'] ?? json['days'] ?? [];
    return CalendarMonthResultDto(
      days: daysRaw is List
          ? daysRaw
              .whereType<Map>()
              .map((e) => CalendarDayActivity.fromJson(
                    Map<String, dynamic>.from(e),
                  ))
              .toList()
          : [],
    );
  }
}

class CalendarDayActivity {
  const CalendarDayActivity({
    required this.date,
    required this.title,
    required this.type,
    this.sessionId,
  });

  final String date;
  final String title;
  final String type;
  final int? sessionId;

  factory CalendarDayActivity.fromJson(Map<String, dynamic> json) {
    return CalendarDayActivity(
      date: (json['Date'] ?? json['date'] ?? '').toString(),
      title: (json['Title'] ?? json['title'] ?? '').toString(),
      type: (json['Type'] ?? json['type'] ?? '').toString(),
      sessionId: _intOrNull(json['SessionId'] ?? json['sessionId']),
    );
  }

  static int? _intOrNull(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    return int.tryParse(v.toString());
  }
}
