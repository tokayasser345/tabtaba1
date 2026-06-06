class MoodEntryModel {
  final int id;
  final int score;
  final String note;
  final String createdAt;

  MoodEntryModel({
    required this.id,
    required this.score,
    required this.note,
    required this.createdAt,
  });

  factory MoodEntryModel.fromJson(Map<String, dynamic> json) {
    return MoodEntryModel(
      id: json['id'] ?? 0,
      score: json['score'] ?? 0,
      note: json['note'] ?? '',
      createdAt: json['createdAt'] ?? '',
    );
  }
}
