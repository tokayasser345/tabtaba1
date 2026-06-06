/// POST /api/Auth/register/patient — RegisterPatientRequest (PDF Page 19–20).
class RegisterPatientRequest {
  const RegisterPatientRequest({
    required this.fullName,
    required this.lName,
    required this.email,
    required this.phone,
    required this.password,
    required this.gender,
    required this.dateOfBirth,
    required this.maritalStatus,
  });

  final String fullName;
  final String lName;
  final String email;
  final String phone;
  final String password;
  final String gender;

  /// ISO 8601 string, e.g. `2026-06-05T10:00:00Z` (PDF Page 20).
  final String dateOfBirth;
  final String maritalStatus;

  Map<String, dynamic> toJson() => {
        'FullName': fullName,
        'L_Name': lName,
        'Email': email,
        'Phone': phone,
        'Password': password,
        'Gender': gender,
        'DateOfBirth': dateOfBirth,
        'MaritalStatus': maritalStatus,
      };
}
