/// POST /api/Auth/select-role — SelectRoleRequest (PDF Page 23).
class SelectRoleRequest {
  const SelectRoleRequest({required this.role});

  /// `Patient` or `Therapist` per UserRole enum.
  final String role;

  Map<String, dynamic> toJson() => {'Role': role};
}
