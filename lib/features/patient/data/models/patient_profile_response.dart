/// GET /api/Patient/profile-details response shape.
class PatientProfileResponse {
  const PatientProfileResponse({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    this.dateOfBirth,
    this.profileImageUrl,
  });

  final String fullName;
  final String email;
  final String phoneNumber;
  final DateTime? dateOfBirth;
  final String? profileImageUrl;

  factory PatientProfileResponse.fromJson(Map<String, dynamic> json) {
    return PatientProfileResponse(
      fullName: _str(json, ['FullName', 'fullName']),
      email: _str(json, ['Email', 'email']),
      phoneNumber: _str(json, ['PhoneNumber', 'phoneNumber', 'phone']),
      dateOfBirth: _parseDate(json['DateOfBirth'] ?? json['dateOfBirth']),
      profileImageUrl: _optionalStr(
        json,
        ['ProfileImageUrl', 'profileImageUrl', 'imageUrl', 'ImageUrl'],
      ),
    );
  }

  static String _str(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final v = json[key];
      if (v != null && v.toString().isNotEmpty) return v.toString();
    }
    return '';
  }

  static String? _optionalStr(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final v = json[key];
      if (v is String && v.isNotEmpty) return v;
    }
    return null;
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String && value.isNotEmpty) return DateTime.tryParse(value);
    return null;
  }
}
