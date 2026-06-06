/// POST /api/Sessions/Create-Appointment — CreateAppointmentCommand (PDF Page 12).
class CreateAppointmentCommand {
  const CreateAppointmentCommand({
    required this.dateTime,
    required this.sessionType,
    required this.durationMinutes,
    required this.locationMode,
    required this.price,
    required this.patientId,
    required this.doctorId,
  });

  final String dateTime;
  final String sessionType;
  final int durationMinutes;
  final String locationMode;
  final double price;
  final int patientId;
  final int doctorId;

  Map<String, dynamic> toJson() => {
        'Date_Time': dateTime,
        'Session_Type': sessionType,
        'Duration_Minutes': durationMinutes,
        'Location_Mode': locationMode,
        'Price': price,
        'PatientId': patientId,
        'DoctorId': doctorId,
      };
}
