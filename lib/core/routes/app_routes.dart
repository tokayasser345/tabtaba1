class AppRoutes {
  /// First screen — resolves tokens + Role then routes to the correct dashboard.
  static const String authGate = '/auth-gate';

  static const String welcome = '/welcome';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String roleSelection = '/role-selection';
  static const String createAccount = '/create-account';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String resetPassword = '/reset-password';
  static const String passwordChanged = '/password-changed';
  static const String patientTabs = '/patient-tabs';

  static const String therapistTabs = '/therapist-tabs';
  static const String therapistRegistrationWelcome = '/therapist-registration-welcome';
}
