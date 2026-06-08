import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/routes/app_routes.dart';
import 'package:tabtaba/core/services/patient_state_service.dart';
import 'package:tabtaba/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:tabtaba/features/auth/presentation/screens/login_screen.dart';
import 'package:tabtaba/features/auth/presentation/screens/otp_verification_screen.dart';
import 'package:tabtaba/features/auth/presentation/screens/password_changed_screen.dart';
import 'package:tabtaba/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:tabtaba/features/auth/presentation/screens/role_selection_screen.dart';
import 'package:tabtaba/features/auth/presentation/screens/register_screen.dart';
import 'package:provider/provider.dart';
import 'package:tabtaba/core/providers/user_provider.dart';
import 'package:tabtaba/features/shared/presentation/navigation/main_tab_shells.dart';
import 'package:tabtaba/features/shared/presentation/screens/onboarding_screen.dart';
import 'package:tabtaba/features/shared/presentation/screens/welcome_screen.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_welcome_screen.dart';
import 'package:tabtaba/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize locale & theme preferences before the first frame
  await PatientStateService().init();
  runApp(const TabtabaApp());
}

class TabtabaApp extends StatelessWidget {
  const TabtabaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to PatientStateService for locale / theme changes
    return ListenableBuilder(
      listenable: PatientStateService(),
      builder: (context, _) {
        final state = PatientStateService();
        return ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MultiProvider(
              providers: [
                ChangeNotifierProvider(create: (_) => UserProvider()),
              ],
              child: MaterialApp(
                title: 'Tabtaba',
                debugShowCheckedModeBanner: false,
                // ── Localisation ──────────────────────────────────────────
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                locale: state.locale,
                // ─────────────────────────────────────────────────────────
                theme: ThemeData(
                  useMaterial3: true,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  primaryColor: AppColors.primary,
                  scaffoldBackgroundColor: AppColors.lightBg,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors.primary,
                    primary: AppColors.primary,
                  ),
                ),
                darkTheme: ThemeData(
                  useMaterial3: true,
                  brightness: Brightness.dark,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  primaryColor: AppColors.primary,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors.primary,
                    primary: AppColors.primary,
                    brightness: Brightness.dark,
                  ),
                ),
                themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
                initialRoute: AppRoutes.welcome,
                onGenerateRoute: (settings) {
                  switch (settings.name) {
                    case AppRoutes.welcome:
                      return MaterialPageRoute<void>(
                        builder: (_) => const WelcomeScreen(),
                        settings: settings,
                      );
                    case AppRoutes.onboarding:
                      return MaterialPageRoute<void>(
                        builder: (_) => const OnboardingScreen(),
                        settings: settings,
                      );
                    case AppRoutes.roleSelection:
                      return MaterialPageRoute<void>(
                        builder: (_) => const RoleSelectionScreen(),
                        settings: settings,
                      );
                    case AppRoutes.login:
                      return MaterialPageRoute<void>(
                        builder: (_) => const LoginScreen(),
                        settings: settings,
                      );
                    case AppRoutes.createAccount:
                      return MaterialPageRoute<void>(
                        builder: (_) => const RegisterScreen(),
                        settings: settings,
                      );
                    case AppRoutes.forgotPassword:
                      return MaterialPageRoute<void>(
                        builder: (_) => const ForgotPasswordScreen(),
                        settings: settings,
                      );
                    case AppRoutes.otpVerification:
                      return MaterialPageRoute<void>(
                        builder: (_) => const OtpVerificationScreen(email: ''),
                        settings: settings,
                      );
                    case AppRoutes.resetPassword:
                      return MaterialPageRoute<void>(
                        builder: (_) => const ResetPasswordScreen(),
                        settings: settings,
                      );
                    case AppRoutes.passwordChanged:
                      return MaterialPageRoute<void>(
                        builder: (_) => const PasswordChangedScreen(),
                        settings: settings,
                      );
                    case AppRoutes.patientTabs:
                      {
                        final initialIndex = (settings.arguments as int?) ?? 0;
                        return MaterialPageRoute<void>(
                          builder: (_) =>
                              PatientTabsShell(initialIndex: initialIndex),
                          settings: settings,
                        );
                      }
                    case AppRoutes.therapistTabs:
                      {
                        final initialIndex = (settings.arguments as int?) ?? 0;
                        return MaterialPageRoute<void>(
                          builder: (_) =>
                              TherapistTabsShell(initialIndex: initialIndex),
                          settings: settings,
                        );
                      }
                    case AppRoutes.therapistRegistrationWelcome:
                      return MaterialPageRoute<void>(
                        builder: (_) =>
                            const TherapistRegistrationWelcomeScreen(),
                        settings: settings,
                      );
                    default:
                      return MaterialPageRoute<void>(
                        builder: (_) => const WelcomeScreen(),
                        settings: settings,
                      );
                  }
                },
              ), // MaterialApp
            ); // MultiProvider
          },
        );
      },
    );
  }
}
