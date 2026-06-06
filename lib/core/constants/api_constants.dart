/// Tabtaba Backend API route constants.
///
/// Source: Tabtaba Backend API Documentation (2026-06-05), Pages 1–7.
/// Base path: `/api/...` → [baseUrl] = `https://tabtaba.onrender.com/api/`
///
/// **Casing warning (PDF Page 1):** Route casing varies — use paths EXACTLY as written.
/// Examples: `/api/Sessions/Get-Sessions` vs `/api/therapist/...`
class ApiConstants {
  ApiConstants._();

  /// Production origin + `/api/` suffix.
  static const String baseUrl = 'https://tabtaba.onrender.com/api/';

  /// SignalR chat hub origin (PDF Page 2) — no `/api/` prefix.
  static const String signalRHubUrl = 'https://tabtaba.onrender.com/hubs/chat';

  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // ── Authentication (PDF Page 1–2) ────────────────────────────────────────

  /// POST /api/Auth/login — Public, rate-limited. Request: LoginRequest.
  static const String login = 'Auth/login';

  /// GET /api/Auth/google-login — Public. Starts Google OAuth redirect.
  static const String googleLogin = 'Auth/google-login';

  /// GET /api/Auth/google-callback — Public. Response: LoginResponse.
  static const String googleCallback = 'Auth/google-callback';

  /// POST /api/Auth/select-role — Public. Request: SelectRoleRequest.
  static const String selectRole = 'Auth/select-role';

  /// POST /api/Auth/forgot-password — Public. Request: ForgotPasswordRequest.
  static const String forgotPassword = 'Auth/forgot-password';

  /// POST /api/Auth/verify-otp — Public. Request: VerifyOtpRequest.
  static const String verifyOtp = 'Auth/verify-otp';

  /// POST /api/Auth/resend-otp — Public. Request: ResendOtpRequest.
  static const String resendOtp = 'Auth/resend-otp';

  /// POST /api/Auth/reset-password — Public. Request: ResetPasswordRequest.
  static const String resetPassword = 'Auth/reset-password';

  /// POST /api/Auth/register/patient — Public. Request: RegisterPatientRequest.
  static const String registerPatient = 'Auth/register/patient';

  /// POST /api/Auth/register/therapist — Public. Request: RegisterTherapistRequest.
  static const String registerTherapist = 'Auth/register/therapist';

  /// POST /api/Auth/refresh-token — Public. Request: RefreshTokenRequest → LoginResponse.
  static const String refreshToken = 'Auth/refresh-token';

  /// POST /api/Auth/logout — Bearer token required.
  static const String logout = 'Auth/logout';

  // ── Chat (PDF Page 2) ──────────────────────────────────────────────────────

  /// GET /api/Chat/conversations — Bearer token.
  static const String conversations = 'Chat/conversations';

  /// GET /api/Chat/messages/{otherUserId} — Bearer token.
  static const String messages = 'Chat/messages';

  /// POST /api/Chat/send — Bearer token. Request: SendMessageRequest.
  static const String chatSend = 'Chat/send';

  // ── Chatbot (Postman: ChatBot/Tabtaba Ai Assistent) ────────────────────────

  /// POST /api/ChatBot/Tabtaba Ai Assistent — Bearer token.
  static const String chatBotAi = 'ChatBot/Tabtaba Ai Assistent';

  // ── Checkout (PDF Page 3) ──────────────────────────────────────────────────

  /// GET /api/Checkout/plans — Bearer token.
  static const String checkoutPlans = 'Checkout/plans';

  /// POST /api/Checkout — Bearer token. Request: CheckoutRequest.
  static const String checkout = 'Checkout';

  // ── Diagnostics (PDF Page 3) ─────────────────────────────────────────────

  /// GET /api/Diagnostics/database — Public in code.
  static const String diagnosticsDatabase = 'Diagnostics/database';

  // ── Doctor (PDF Page 3) ────────────────────────────────────────────────────

  /// GET /api/Doctor/dashboard — Bearer token.
  static const String doctorDashboard = 'Doctor/dashboard';

  /// POST /api/Doctor/session-notes — Bearer token.
  static const String doctorSessionNotes = 'Doctor/session-notes';

  /// POST /api/Doctor/emotional-status — Bearer token.
  static const String doctorEmotionalStatus = 'Doctor/emotional-status';

  /// GET /api/Doctor/patient-report/{patientId} — Bearer token.
  static const String doctorPatientReport = 'Doctor/patient-report';

  /// GET /api/Doctor — Bearer token. Query: GetDoctorsQuery.
  static const String getDoctors = 'Doctor';

  /// GET /api/Doctor/schedule?weekStartDate=YYYY-MM-DD — Bearer token.
  static const String doctorSchedule = 'Doctor/schedule';

  // ── Earnings (PDF Page 3) ──────────────────────────────────────────────────

  /// GET /api/Earnings/{doctorId} — Bearer token.
  static const String earnings = 'Earnings';

  /// POST /api/Earnings/withdraw — Bearer token.
  static const String earningsWithdraw = 'Earnings/withdraw';

  // ── Knowledge (PDF Page 4) ─────────────────────────────────────────────────

  /// GET /api/Knowledge — Public. Query: GetKnowledgeListQuery.
  static const String knowledge = 'Knowledge';

  /// GET /api/Knowledge/saved — Bearer token.
  static const String knowledgeSaved = 'Knowledge/saved';

  // ── Patient (PDF Page 4–5) ─────────────────────────────────────────────────

  /// GET /api/Patient/Patient-dashboard — Bearer token. Response: UserHomeResponse.
  static const String patientDashboard = 'Patient/Patient-dashboard';

  /// POST /api/Patient/add-mood — Bearer token. Request: AddMoodLogCommand.
  static const String addMood = 'Patient/add-mood';

  /// GET /api/Patient/calendar-month-activities — Bearer token.
  static const String calendarActivities = 'Patient/calendar-month-activities';

  /// GET /api/Patient/mood-stats — Bearer token. Response: MoodAnalyticsResponse.
  static const String moodStats = 'Patient/mood-stats';

  /// GET /api/Patient/profile-details — Bearer token.
  static const String profileDetails = 'Patient/profile-details';

  /// PUT /api/Patient/update-profile — Bearer token. Request: UpdateUserProfileCommand.
  static const String updateProfile = 'Patient/update-profile';

  /// GET /api/Patient/favorites — Bearer token.
  static const String patientFavorites = 'Patient/favorites';

  // ── Payment (PDF Page 5) ───────────────────────────────────────────────────

  /// POST /api/Payment/add-card — Bearer token.
  static const String paymentAddCard = 'Payment/add-card';

  /// POST /api/Payment/vodafone-pay — Bearer token.
  static const String vodafonePay = 'Payment/vodafone-pay';

  /// POST /api/Payment/fawry-pay — Bearer token.
  static const String fawryPay = 'Payment/fawry-pay';

  /// GET /api/Payment/transaction/{paymentId} — Bearer token.
  static const String paymentTransaction = 'Payment/transaction';

  // ── Profile (PDF Page 5) ───────────────────────────────────────────────────

  /// GET /api/Profile/me — Bearer token.
  static const String profileMe = 'Profile/me';

  // ── Relax Zone (PDF Page 5) ────────────────────────────────────────────────

  /// GET /api/RelaxZone/content — Public. Query: category.
  static const String relaxZoneContent = 'RelaxZone/content';

  /// POST /api/RelaxZone/log-activity — Bearer token expected.
  static const String relaxZoneLogActivity = 'RelaxZone/log-activity';

  // ── Schedules (PDF Page 5) ─────────────────────────────────────────────────

  /// GET /api/Schedules/available-slots — Bearer token.
  static const String availableSlots = 'Schedules/available-slots';

  // ── Sessions (PDF Page 5–6) ─────────────────────────────────────────────────

  /// GET /api/Sessions/Get-Sessions — Bearer token. Response: SessionTrackResponse.
  static const String getSessions = 'Sessions/Get-Sessions';

  /// GET /api/Sessions/profile-Therapist/{id} — Bearer token.
  static const String therapistProfile = 'Sessions/profile-Therapist';

  /// POST /api/Sessions/calendar-booking — Bearer token.
  static const String calendarBooking = 'Sessions/calendar-booking';

  /// POST /api/Sessions/confirm-booking — Bearer token.
  static const String confirmBooking = 'Sessions/confirm-booking';

  /// POST /api/Sessions/Create-Appointment — Bearer token. ErrorCodes: NO_SESSIONS, DOCTOR_MISMATCH.
  static const String createAppointment = 'Sessions/Create-Appointment';

  /// PUT /api/Sessions/cancel-appointment — Bearer token.
  static const String cancelAppointment = 'Sessions/cancel-appointment';

  /// GET /api/Sessions/upcoming-session-reminder/{patientId} — Bearer token.
  static const String upcomingSessionReminder = 'Sessions/upcoming-session-reminder';

  /// POST /api/Sessions/submit-feedback — Bearer token.
  static const String submitFeedback = 'Sessions/submit-feedback';

  /// POST /api/Sessions/save-session-note — Bearer token.
  static const String saveSessionNote = 'Sessions/save-session-note';

  /// POST /api/Sessions/save-emotional-status — Bearer token.
  static const String saveEmotionalStatus = 'Sessions/save-emotional-status';

  // ── Settings (PDF Page 6) ────────────────────────────────────────────────────

  /// GET /api/Settings/Get-settings — Bearer token.
  static const String getSettings = 'Settings/Get-settings';

  /// PUT /api/Settings/Update-settings — Bearer token.
  static const String updateSettings = 'Settings/Update-settings';

  /// PUT /api/Settings/privacy-settings — Bearer token.
  static const String privacySettings = 'Settings/privacy-settings';

  /// GET /api/Settings/notifications-settings — Bearer token.
  static const String notificationsSettings = 'Settings/notifications-settings';

  /// PUT /api/Settings/update-notifications — Bearer token.
  static const String updateNotifications = 'Settings/update-notifications';

  // ── Therapist Onboarding (PDF Page 6–7) — lowercase `/api/therapist/...` ───

  static const String therapistProfessionalInfo = 'therapist/professional-info';
  static const String therapistUploadCv = 'therapist/upload-cv';
  static const String therapistCompleteProfile = 'therapist/complete-profile';
  static const String therapistAddAvailability = 'therapist/add-availability';
  static const String therapistSubmitCriteria = 'therapist/submit-criteria';
  static const String therapistAvailability = 'therapist/availability';
  static const String therapistRequiredDocuments = 'therapist/required-documents';
  static const String therapistVerification = 'therapist/verification';
  static const String therapistPersonalInfo = 'therapist/personal-info';
  static const String therapistEducation = 'therapist/education';

  // ── Therapist Profile (PDF Page 7) — PascalCase `/api/Therapist/...` ─────────

  /// GET /api/Therapist/{therapistId} — Bearer token.
  static const String therapistById = 'Therapist';

  /// Appointment error codes from POST /api/Sessions/Create-Appointment (PDF Page 29).
  static const String errorCodeNoSessions = 'NO_SESSIONS';
  static const String errorCodeDoctorMismatch = 'DOCTOR_MISMATCH';

  /// Routes that must NOT receive an Authorization header (PDF Pages 1–2).
  static const List<String> publicRoutes = [
    login,
    googleLogin,
    googleCallback,
    selectRole,
    forgotPassword,
    verifyOtp,
    resendOtp,
    resetPassword,
    registerPatient,
    registerTherapist,
    refreshToken,
    diagnosticsDatabase,
    knowledge,
    relaxZoneContent,
    therapistProfessionalInfo,
    therapistUploadCv,
    therapistCompleteProfile,
    therapistAddAvailability,
    therapistSubmitCriteria,
    therapistAvailability,
    therapistRequiredDocuments,
    therapistVerification,
    therapistPersonalInfo,
    therapistEducation,
    chatBotAi,
  ];

  /// Returns true when the request path matches a documented public route.
  static bool isPublicRoute(String path) {
    final normalized = path.toLowerCase();
    return publicRoutes.any(
      (route) => normalized.contains(route.toLowerCase()),
    );
  }
}
