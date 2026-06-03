import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_personal_info_screen.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

class TherapistRegistrationRequirementsScreen extends StatelessWidget {
  const TherapistRegistrationRequirementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),
            const TabtabaLogoRegistration(size: 163),
            SizedBox(height: 20.h),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 20.sp),
                        children: const [
                          TextSpan(text: 'Required criteria ', style: TextStyle(color: kGreen, fontWeight: FontWeight.bold)),
                          TextSpan(text: 'for ', style: TextStyle(color: kTextDark, fontWeight: FontWeight.bold)),
                          TextSpan(text: 'each ', style: TextStyle(color: kTextDark, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                          TextSpan(text: 'category:', style: TextStyle(color: kTextDark, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    const _CategoryCard(
                      icon: Icons.medical_services_outlined,
                      title: 'Psychiatrist',
                      requirements: [
                        'Graduation certificate',
                        'Professional license',
                        'Medical association certificate',
                        'Postgraduate degree (Master\'s or PhD)',
                      ],
                    ),
                    SizedBox(height: 16.h),
                    const _CategoryCard(
                      icon: Icons.psychology_outlined,
                      title: 'Clinical\nPsychotherapist',
                      requirements: [
                        'Master of Science or Arts in Clinical Psychology',
                        'Years of clinical experience',
                        'Proof of supervision',
                      ],
                    ),
                    SizedBox(height: 16.h),
                    const _CategoryCard(
                      icon: Icons.chat_bubble_outline,
                      title: 'Psychological\nCounselor',
                      requirements: [
                        'Master of Science or Arts in Psychology',
                        'Years of experience in psychological counseling',
                        'Proof of supervision',
                      ],
                    ),
                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: RegistrationGreenButton(
              label: 'Continue',
              icon: Icons.arrow_forward,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TherapistRegistrationPersonalInfoScreen()),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> requirements;

  const _CategoryCard({required this.icon, required this.title, required this.requirements});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: kGreen.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                child: Icon(icon, color: kGreen, size: 22.w),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: kTextDark, height: 1.2),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ...requirements.map(
                (req) => Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: kGreen, size: 20.w),
                  SizedBox(width: 10.w),
                  Expanded(child: Text(req, style: TextStyle(fontSize: 14.sp, color: kTextDark))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
