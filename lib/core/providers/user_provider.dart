import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  String? name;
  String? email;
  String? mobile;
  String? password;
  DateTime? dateOfBirth;
  String? gender;
  String? maritalStatus;

  void updateProfile({
    String? name,
    String? email,
    String? mobile,
    String? password,
    DateTime? dateOfBirth,
    String? gender,
    String? maritalStatus,
  }) {
    if (name != null) this.name = name;
    if (email != null) this.email = email;
    if (mobile != null) this.mobile = mobile;
    if (password != null) this.password = password;
    if (dateOfBirth != null) this.dateOfBirth = dateOfBirth;
    if (gender != null) this.gender = gender;
    if (maritalStatus != null) this.maritalStatus = maritalStatus;
    notifyListeners();
  }

  void clear() {
    name = null;
    email = null;
    mobile = null;
    password = null;
    dateOfBirth = null;
    gender = null;
    maritalStatus = null;
    notifyListeners();
  }
}
