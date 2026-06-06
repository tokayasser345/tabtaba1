/// POST /api/Patient/add-mood — AddMoodLogCommand (PDF Page 8–9).
class AddMoodLogCommand {
  const AddMoodLogCommand({required this.status, required this.note});

  final String status;
  final String note;

  Map<String, dynamic> toJson() => {
        'Status': status,
        'Note': note,
      };
}
