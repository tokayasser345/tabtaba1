import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/l10n/app_localizations.dart';
import 'package:tabtaba/core/widgets/app_localizations_ext.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_calendar_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_chatbot_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_home_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_profile_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_relax_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_sessions_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_stats_screen.dart';
import 'package:tabtaba/features/shared/presentation/screens/chat_screen.dart';
import 'package:tabtaba/features/shared/presentation/screens/messages_screen.dart';
import 'package:tabtaba/features/therapist/presentation/screens/therapist_earnings_screen.dart';
import 'package:tabtaba/features/therapist/presentation/screens/therapist_home_screen.dart';
import 'package:tabtaba/features/therapist/presentation/screens/therapist_profile_screen.dart';
import 'package:tabtaba/features/therapist/presentation/screens/therapist_schedule_screen.dart';

// ─── Screens Exports (Organized & Deduplicated) ──────────────────────────────
export 'package:tabtaba/features/auth/presentation/screens/forgot_password_screen.dart';
export 'package:tabtaba/features/auth/presentation/screens/login_screen.dart';
export 'package:tabtaba/features/auth/presentation/screens/password_changed_screen.dart';
export 'package:tabtaba/features/auth/presentation/screens/reset_password_screen.dart';
export 'package:tabtaba/features/auth/presentation/screens/role_selection_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_calendar_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_chatbot_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_digital_wallet_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_home_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_profile_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_relax_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_sessions_screen.dart';
export 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_stats_screen.dart';
export 'package:tabtaba/features/sessions/presentation/screens/active_session_screen.dart';
export 'package:tabtaba/features/sessions/presentation/screens/session_end_screen.dart';
export 'package:tabtaba/features/shared/presentation/screens/messages_screen.dart';
export 'package:tabtaba/features/shared/presentation/screens/notifications_screen.dart';
export 'package:tabtaba/features/shared/presentation/screens/onboarding_screen.dart';
export 'package:tabtaba/features/shared/presentation/screens/welcome_screen.dart';
export 'package:tabtaba/features/shared/presentation/screens/chat_screen.dart';
export 'package:tabtaba/features/therapist/presentation/screens/therapist_earnings_screen.dart';
export 'package:tabtaba/features/therapist/presentation/screens/therapist_home_screen.dart';
export 'package:tabtaba/features/therapist/presentation/screens/therapist_profile_screen.dart';
export 'package:tabtaba/features/therapist/presentation/screens/therapist_schedule_screen.dart';


// ─── Shared Constants ────────────────────────────────────────────────────────
const kGreen = AppColors.primary;
const kGreenLight = Color(0xFFE8F7EE);
const kGreenDark = Color(0xFF1E7A42);
const kTextDark = Color(0xFF1A2E22);
const kTextGrey = Color(0xFF8A9E92);

// ─── Scaffolds ───────────────────────────────────────────────────────────────

class RegistrationScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;
  final bool resizeToAvoidBottomInset;

  const RegistrationScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: AppColors.verticalBackgroundGradient,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        body: body,
        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}

class TherapistRegistrationHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final IconData titleIcon;
  final String? mainTitle;
  final String? description;

  const TherapistRegistrationHeader({
    super.key,
    required this.currentStep,
    this.totalSteps = 5,
    required this.title,
    required this.titleIcon,
    this.mainTitle,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(bottom: 24.h),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF0F7FF), Colors.white],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Logo Section
          Center(
            child: Image.asset(
              AppAssets.logo,
              width: 135.w,
              height: 135.h,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 16.h),

          if (mainTitle != null) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                mainTitle!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.successGreen,
                  height: 1.2,
                ),
              ),
            ),
            SizedBox(height: 8.h),
          ],

          if (description != null) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                description!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textGrey,
                  height: 1.4,
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],

          // Title Section
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(titleIcon, color: kGreen, size: 22.sp),
              SizedBox(width: 8.w),
              Text(
                title,
                style: TextStyle(
                  color: kGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 22.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          // Progress Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'STEP $currentStep OF $totalSteps',
                  style: TextStyle(
                    color: kGreen,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3.r),
                  child: LinearProgressIndicator(
                    value: currentStep / totalSteps,
                    backgroundColor: const Color(0xFFE0F2F1),
                    color: kGreen,
                    minHeight: 6.h,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Custom Widgets ──────────────────────────────────────────────────────────

class TabtabaLogoRegistration extends StatelessWidget {
  final bool large;
  final double? size;

  const TabtabaLogoRegistration({super.key, this.large = false, this.size});

  @override
  Widget build(BuildContext context) {
    if (!large) {
      // Small Logo Version (for other screens)
      double effectiveSize = size ?? 50.w;
      return Image.asset(
        AppAssets.logo,
        width: effectiveSize,
        height: effectiveSize,
        fit: BoxFit.contain,
      );
    }

    // Large Version (Welcome Screen) with Full Control
    return Column(
      children: [
        SizedBox(height: 44.h),

        // Title Text
        Text(
          'WELCOME TO',
          style: GoogleFonts.frijole(
            fontSize: 30.sp,
            color: kGreen,
            // fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 30.h), // Space between text and image

        // Hero Image Stack
        SizedBox(
          height: 180.h,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none, // Allows elements to overflow slightly if needed
            children: [
              // 1. Background: Doctor Image
              Positioned(
                top: 50.h,
                child: Image.asset(
                  AppAssets.doctor,
                  width: 196.w,
                  height:126.h,
                  // fit: BoxFit.contain,
                ),
              ),

              // 2. Foreground: Tabtaba Logo (Splash1)
              Positioned(
                bottom: 20.h,// Controlled Offset
                child: Image.asset(
                  AppAssets.splash1,
                  width: 578.w,
                  height: 385.h,
                  // fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 20.h,),
      ],
    );
  }
}

class RegistrationGreenButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool fullWidth;

  const RegistrationGreenButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: 54.h,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: kGreen,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            if (icon != null) ...[SizedBox(width: 8.w), Icon(icon, size: 18.w)],
          ],
        ),
      ),
    );
  }
}

class StepProgressBarRegistration extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const StepProgressBarRegistration({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Step $currentStep of $totalSteps', style: TextStyle(color: kTextGrey, fontSize: 13.sp)),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: LinearProgressIndicator(
            value: currentStep / totalSteps,
            backgroundColor: const Color(0xFFD4EAD9),
            color: kGreen,
            minHeight: 8.h,
          ),
        ),
      ],
    );
  }
}

class RegistrationFormLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const RegistrationFormLabel({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: kGreen, size: 18.w),
        SizedBox(width: 8.w),
        Text(label, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700, color: kGreen)),
      ],
    );
  }
}

class RegistrationTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType keyboardType;
  final IconData? prefixIcon;

  const RegistrationTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: kTextGrey, fontSize: 14.sp),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: kTextGrey, size: 20.w) : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        border: _border(),
        enabledBorder: _border(),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: kGreen, width: 1.5),
        ),
      ),
    );
  }

  OutlineInputBorder _border() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: const BorderSide(color: Color(0xFFE0EDE6)),
  );
}

class RegistrationDropdownField<T> extends StatelessWidget {
  final String hint;
  final T? value;
  final List<T> items;
  final ValueChanged<T?> onChanged;

  const RegistrationDropdownField({
    super.key,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: const Color(0xFFE0EDE6)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          isExpanded: true,
          hint: Text(hint, style: TextStyle(color: kTextGrey, fontSize: 14.sp)),
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down, color: kTextGrey),
          style: TextStyle(color: kTextDark, fontSize: 14.sp),
          onChanged: onChanged,
          items: items.map((item) => DropdownMenuItem<T>(value: item, child: Text(item.toString()))).toList(),
        ),
      ),
    );
  }
}

class RegistrationBottomNavBar extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onNext;

  const RegistrationBottomNavBar({super.key, required this.onBack, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          child: Row(
            children: [
              TextButton.icon(
                onPressed: onBack,
                icon: Icon(Icons.arrow_back, color: kTextDark, size: 18.w),
                label: Text('Back', style: TextStyle(color: kTextDark, fontSize: 15.sp)),
              ),
              const Spacer(),
              SizedBox(
                height: 50.h,
                child: ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
                    padding: EdgeInsets.symmetric(horizontal: 28.w),
                  ),
                  child: Row(
                    children: [
                      Text('Next Step', style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold)),
                      SizedBox(width: 8.w),
                      Icon(Icons.arrow_forward, size: 18.w),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 80});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: size.w,
          height: size.h,
          child: ClipOval(
            child: Image.asset(
              AppAssets.appLogo,
              width: size.w,
              height: size.h,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
              isAntiAlias: true,
              errorBuilder: (context, error, stackTrace) => Container(
                width: size.w,
                height: size.h,
                decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppColors.blueGreenGradient),
                child: Icon(Icons.favorite, color: Colors.white, size: (size * 0.5).w),
              ),
            ),
          ),
        ),
        SizedBox(height: 8.h),
      ],
    );
  }
}

class GreenButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool outlined;
  final bool isLoading;

  const GreenButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.outlined = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        width: double.infinity,
        height: 54.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          gradient: outlined ? null : const LinearGradient(colors: [AppColors.greenGradientStart, AppColors.greenGradientEnd]),
          border: outlined ? Border.all(color: AppColors.primary, width: 2.w) : null,
          color: outlined ? Colors.transparent : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              SizedBox(
                width: 20.w,
                height: 20.w,
                child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              )
            else ...[
              if (icon != null) ...[
                Icon(icon, color: outlined ? AppColors.primary : Colors.white, size: 20.w),
                SizedBox(width: 8.w),
              ],
              Text(
                label,
                style: TextStyle(
                  color: outlined ? AppColors.primary : Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final bool obscure;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 14.sp)),
        SizedBox(height: 8.h),
        TextField(
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.textGrey),
            prefixIcon: Icon(icon, color: AppColors.textGrey, size: 20.w),
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(vertical: 14.h),
            border: _border(),
            enabledBorder: _border(),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(12.r),
    borderSide: const BorderSide(color: AppColors.border),
  );
}

Widget buildBottomNav(
  BuildContext context,
  int current, {
  bool isTherapist = true,
  void Function(int index)? onTabSelected,
}) {
  final l = AppLocalizations.of(context)!;
  final therapistItems = <({IconData outline, IconData filled, String label})>[
    (outline: Icons.home_outlined, filled: Icons.home_rounded, label: l.translate('Home')),
    (outline: Icons.calendar_month_outlined, filled: Icons.calendar_month, label: l.translate('Schedule')),
    (outline: Icons.chat_bubble_outline, filled: Icons.chat_bubble_rounded, label: l.translate('Messages')),
    (outline: Icons.account_balance_wallet_outlined, filled: Icons.account_balance_wallet, label: l.translate('Earnings')),
    (outline: Icons.person_outline, filled: Icons.person, label: l.translate('Profile')),
  ];
  final patientItems = <({IconData outline, IconData filled, String label})>[
    (outline: Icons.home_outlined, filled: Icons.home_rounded, label: l.translate('Home')),
    (outline: Icons.calendar_month_outlined, filled: Icons.calendar_month_outlined, label: l.translate('Calendar')),
    (outline: Icons.video_library_outlined, filled: Icons.video_library_rounded, label: l.translate('Sessions')),
    (outline: Icons.chat_bubble_outline, filled: Icons.chat_bubble_rounded, label: l.translate('Chat')),
    (outline: Icons.spa_outlined, filled: Icons.spa_rounded, label: l.translate('Relax')),
    (outline: Icons.bar_chart_outlined, filled: Icons.bar_chart_rounded, label: l.translate('Stats')),
    (outline: Icons.person_outline, filled: Icons.person, label: l.translate('Profile')),
  ];
  final items = isTherapist ? therapistItems : patientItems;

  void goToTab(int i) {
    if (i == current) return;
    if (onTabSelected != null) {
      onTabSelected(i);
      return;
    }
    if (isTherapist) {
      final screens = <Widget>[
        const TherapistHomeScreen(),
        const TherapistScheduleScreen(),
        const MessagesScreen(isTherapist: true),
        const EarningsScreen(),
        const TherapistProfileScreen(),
      ];
      Navigator.pushReplacement(context, MaterialPageRoute<void>(builder: (_) => screens[i]));
    } else {
      final screens = <Widget>[
        const PatientHomeScreen(),
        const PatientCalendarScreen(),
        const TherapistsListScreen(),
        const ChatScreen(),
        const RelaxScreen(),
        const StatsScreen(),
        const PatientProfileScreen(),
      ];
      Navigator.pushReplacement(context, MaterialPageRoute<void>(builder: (_) => screens[i]));
    }
  }

  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [BoxShadow(color: const Color(0x15000000), blurRadius: 10.r, offset: Offset(0, -2.h))],
    ),
    child: SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (i) {
            final selected = i == current;
            final spec = items[i];
            return Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => goToTab(i),
                  borderRadius: BorderRadius.circular(12.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          selected ? spec.filled : spec.outline,
                          color: selected ? AppColors.primary : AppColors.textGrey,
                          size: selected ? 24.w : 22.w,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          spec.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 9.sp,
                            color: selected ? AppColors.primary : AppColors.textGrey,
                            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    ),
  );
}

Widget buildAIChatButton(BuildContext context) {
  return GestureDetector(
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatbotScreen())),
    child: Container(
      width: 56.w,
      height: 56.w,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.greenGradientStart, AppColors.greenGradientEnd],
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.4),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Icon(Icons.smart_toy_outlined, color: Colors.white, size: 26.w),
    ),
  );
}
