/// POST /api/Auth/register/therapist — camelCase body (Postman + user spec).
class RegisterTherapistRequest {
  const RegisterTherapistRequest({
    required this.fullName,
    required this.lName,
    required this.email,
    required this.phone,
    required this.password,
    required this.gender,
    required this.specialization,
    required this.yearsOfExperience,
    required this.licenseNumber,
  });

  final String fullName;
  final String lName;
  final String email;
  final String phone;
  final String password;
  final String gender;
  final String specialization;
  final int yearsOfExperience;
  final String licenseNumber;

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'l_Name': lName,
        'email': email,
        'phone': phone,
        'password': password,
        'gender': gender,
        'specialization': specialization,
        'yearsOfExperience': yearsOfExperience,
        'licenseNumber': licenseNumber,
      };
}
