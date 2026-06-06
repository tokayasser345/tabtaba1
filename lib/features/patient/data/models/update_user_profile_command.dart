/// PUT /api/Patient/update-profile — UpdateUserProfileCommand (PDF Page 27).
class UpdateUserProfileCommand {
  const UpdateUserProfileCommand({
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.dateOfBirth,
    this.profileImageUrl,
  });

  final String fullName;
  final String phoneNumber;
  final String email;
  final String dateOfBirth;
  final String? profileImageUrl;

  Map<String, dynamic> toJson() => {
        'FullName': fullName,
        'PhoneNumber': phoneNumber,
        'Email': email,
        'DateOfBirth': dateOfBirth,
        if (profileImageUrl != null) 'ProfileImageUrl': profileImageUrl,
      };
}
