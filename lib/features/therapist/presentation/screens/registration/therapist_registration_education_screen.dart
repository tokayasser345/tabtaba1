import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

class TherapistRegistrationEducationScreen extends StatefulWidget {
  const TherapistRegistrationEducationScreen({super.key});

  @override
  State<TherapistRegistrationEducationScreen> createState() => _TherapistRegistrationEducationScreenState();
}

class _TherapistRegistrationEducationScreenState extends State<TherapistRegistrationEducationScreen> {
  String? selectedDegree;
  String? selectedYear;
  final TextEditingController _uniController = TextEditingController();

  final List<String> degrees = [
    'Bachelor\'s Degree',
    'Master\'s Degree',
    'PhD',
    'Medical Degree (MD)',
    'Postgraduate Diploma',
  ];

  final List<String> years = List.generate(40, (i) => (2024 - i).toString());

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const TabtabaLogoRegistration(large: true),
                  SizedBox(height: 24.h),
                  Text(
                    'Start your journey as a therapist',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.successGreen,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Create your account to help others and grow your professional impact.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textGrey,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Step Indicator
              Row(
                children: [
                  const Icon(Icons.school_outlined, color: AppColors.successGreen),
                  SizedBox(width: 8.w),
                  Text(
                    'Education & Qualifications',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.successGreen,
                    ),
                  ),
                ],
              ),
              Text(
                'STEP 2 OF 5',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.successGreen,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Please provide details about your academic background and language proficiency to help us tailor your professional profile.',
                style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5),
              ),
              SizedBox(height: 24.h),
                    const RegistrationFormLabel(icon: Icons.school_outlined, label: 'Highest Degree'),
                    SizedBox(height: 8.h),
                    RegistrationDropdownField<String>(
                      hint: 'Select your degree',
                      value: selectedDegree,
                      items: degrees,
                      onChanged: (v) => setState(() => selectedDegree = v),
                    ),
                    SizedBox(height: 20.h),
                    const RegistrationFormLabel(icon: Icons.calendar_today_outlined, label: 'Graduation Year'),
                    SizedBox(height: 8.h),
                    RegistrationDropdownField<String>(
                      hint: 'Select year',
                      value: selectedYear,
                      items: years,
                      onChanged: (v) => setState(() => selectedYear = v),
                    ),
                    SizedBox(height: 20.h),
                    const RegistrationFormLabel(icon: Icons.school_outlined, label: 'University Name'),
                    SizedBox(height: 8.h),
                    RegistrationTextField(
                      controller: _uniController,
                      hint: 'Enter the name of your institution',
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),

        );

  }
}
