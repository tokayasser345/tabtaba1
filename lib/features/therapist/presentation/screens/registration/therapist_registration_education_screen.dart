import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_professional_details_screen.dart';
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

  final List<String> years = List.generate(40, (i) => (DateTime.now().year - i).toString());

  @override
  void dispose() {
    _uniController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: Column(
          children: [
            const TherapistRegistrationHeader(
              currentStep: 2,
              title: 'Education & Qualifications',
              titleIcon: Icons.school_outlined,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.w),
                  margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Please provide details about your academic background and language proficiency to help us tailor your professional profile.',
                        style: TextStyle(fontSize: 14.sp, color: kTextGrey, height: 1.5),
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
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: RegistrationBottomNavBar(
        onBack: () => Navigator.pop(context),
        onNext: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TherapistRegistrationProfessionalDetailsScreen()),
        ),
      ),
    );
  }
}
