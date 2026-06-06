import 'package:flutter/material.dart';
import 'package:tabtaba/core/routes/app_routes.dart';

/// Smart role-based routing after login / app startup.
///
/// LoginResponse.Role (PDF Page 18): Patient | Therapist | Doctor | PendingVerification
class AuthRouter {
  AuthRouter._();

  /// Returns the named route for [role], or [AppRoutes.roleSelection] when unset.
  static String routeForRole(String? role) {
    if (role == null || role.trim().isEmpty) {
      return AppRoutes.roleSelection;
    }

    switch (role.trim().toLowerCase()) {
      case 'patient':
        return AppRoutes.patientTabs;
      case 'therapist':
      case 'doctor':
        return AppRoutes.therapistTabs;
      case 'pendingverification':
        return AppRoutes.roleSelection;
      default:
        return AppRoutes.roleSelection;
    }
  }

  /// Whether the user must pick a role before entering the app.
  static bool requiresRoleSelection(String? role) {
    if (role == null || role.trim().isEmpty) return true;
    return role.trim().toLowerCase() == 'pendingverification';
  }

  /// Clears the navigation stack and lands on the dashboard for [role].
  static void navigateForRole(BuildContext context, String? role) {
    final route = routeForRole(role);
    Navigator.pushNamedAndRemoveUntil(context, route, (_) => false);
  }
}
