import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_requirements_screen.dart';

class TherapistRegistrationWelcomeScreen extends StatelessWidget {
  const TherapistRegistrationWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              const TabtabaLogoRegistration(large: true),
              // Unified Layout Content
              Column(
                children: [
                  SizedBox(height: 10.h),
                  // 3 feature cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _FeatureItem(
                        icon: Icons.calendar_month_outlined,
                        label: 'Manage\nSessions',
                      ),
                      _FeatureItem(
                        icon: Icons.bar_chart,
                        label: 'Track Patient\nProgress',
                      ),
                      _FeatureItem(
                        icon: Icons.lock,
                        label: 'Secure &\nConfidential',
                      ),
                    ],
                  ),
                  SizedBox(height: 65.h),
                  // 4-step flow timeline
                  const RegistrationStepsTimeline(),
                  SizedBox(height: 48.h),
                  RegistrationGreenButton(
                    label: 'Join Us Now',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const TherapistRegistrationRequirementsScreen(),
                      ),
                    ),
                  ),
                ],
              ),
              // SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}

class RegistrationStepsTimeline extends StatelessWidget {
  const RegistrationStepsTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      {'icon': Icons.touch_app, 'label': 'Click to\nJoin'},
      {'icon': Icons.description, 'label': 'Upload\nCV'},
      {'icon': Icons.person_outline, 'label': 'Complete\nProfile'},
      {'icon': Icons.calendar_today_outlined, 'label': 'Add\nAvailability'},
    ];

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Background connecting line
            Positioned(
              top: 85.h, // Positioned exactly at the center of the circles
              left: 40.w,
              right: 40.w,
              child: Container(height: 2.h, color: AppColors.success),
            ),
            // Icons and Circles
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: steps.map((step) {
                return Column(
                  children: [
                    // Icon Box
                    Container(
                      width: 54.w,
                      height: 54.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10.r,
                            offset: Offset(0, 4.h),
                          ),
                        ],
                      ),
                      child: Icon(
                        step['icon'] as IconData,
                        color: AppColors.primaryDark,
                        size: 35.w,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    // Circle Node
                    Container(
                      width: 14.w,
                      height: 14.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.success, width: 2.w),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    // Label
                    SizedBox(
                      width: 80.w,
                      child: Text(
                        step['label'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ],
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: kGreenDark, size: 28.w),
        SizedBox(height: 6.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.sp,
            color: kTextDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
