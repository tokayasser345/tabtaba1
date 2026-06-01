import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_requirements_screen.dart';
import '../../../../../core/constants/app_assets.dart';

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
              // SizedBox(height: 32.h),
              // Text(
              //   'WELCOME TO',
              //   style: TextStyle(
              //     color: kGreen,
              //     fontSize: 16.sp,
              //     fontWeight: FontWeight.w800,
              //     letterSpacing: 2,
              //   ),
              // ),
              SizedBox(height: 12.h),
              const TabtabaLogoRegistration(large: true),
              SizedBox(height: 24.h),
              // Doctor illustration placeholder
              Container(
                height: 180.h,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [

                      // Doctor icon
                      Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Image.asset(AppAssets.doctor,
                        width: 196,
                        height: 126,),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 28.h),
              // 3 feature cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _FeatureItem(icon: Icons.calendar_today_outlined, label: 'Manage\nSessions'),
                  _FeatureItem(icon: Icons.bar_chart, label: 'Track Patient\nProgress'),
                  _FeatureItem(icon: Icons.lock_outline, label: 'Secure &\nConfidential'),
                ],
              ),
              SizedBox(height: 32.h),
              // 4-step flow
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _StepItem(icon: Icons.touch_app_outlined, label: 'Click to\nJoin'),
                  _StepItem(icon: Icons.upload_file_outlined, label: 'Upload\nCV'),
                  _StepItem(icon: Icons.person_outline, label: 'Complete\nProfile'),
                  _StepItem(icon: Icons.calendar_month_outlined, label: 'Add\nAvailability'),
                ],
              ),
              SizedBox(height: 32.h),
              RegistrationGreenButton(
                label: 'Join Us Now',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TherapistRegistrationRequirementsScreen()),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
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
        Icon(icon, color: kGreen, size: 28.w),
        SizedBox(height: 6.h),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12.sp, color: kTextDark)),
      ],
    );
  }
}

class _StepItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StepItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 50.w,
          height: 50.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8.r)],
          ),
          child: Icon(icon, color: kGreen, size: 26.w),
        ),
        SizedBox(height: 6.h),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 11.sp, color: kGreen, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
