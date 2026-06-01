import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_availability_screen.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

class TherapistRegistrationProfessionalDetailsScreen extends StatefulWidget {
  const TherapistRegistrationProfessionalDetailsScreen({super.key});

  @override
  State<TherapistRegistrationProfessionalDetailsScreen> createState() => _TherapistRegistrationProfessionalDetailsScreenState();
}

class _TherapistRegistrationProfessionalDetailsScreenState extends State<TherapistRegistrationProfessionalDetailsScreen> {
  String? selectedCategory;
  final TextEditingController _specController = TextEditingController();
  final TextEditingController _yearsController = TextEditingController();
  final TextEditingController _licenseNumberController = TextEditingController();
  String? selectedAuthority;

  final List<String> categories = ['Psychiatrist', 'Clinical Psychotherapist', 'Psychological Counselor'];
  final List<String> authorities = ['Egyptian Medical Syndicate', 'Arab Board', 'ACGME International', 'Other'];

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
                  const Icon(Icons.work_outline, color: AppColors.successGreen),
                  SizedBox(width: 8.w),
                  Text(
                    'Professional Registration',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.successGreen,
                    ),
                  ),
                ],
              ),
              Text(
                'STEP 3 OF 5',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.successGreen,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 20.h),
              Text('*Professional Category',
                  style: TextStyle(fontSize: 14.sp, color: kTextDark, fontWeight: FontWeight.w600)),
              SizedBox(height: 8.h),
                    RegistrationDropdownField<String>(
                      hint: 'Select category',
                      value: selectedCategory,
                      items: categories,
                      onChanged: (v) => setState(() => selectedCategory = v),
                    ),
                    SizedBox(height: 20.h),
                    Text('*Specialization',
                        style: TextStyle(fontSize: 14.sp, color: kTextDark, fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    RegistrationTextField(
                      controller: _specController,
                      hint: 'e.g. Cognitive Behavioral Therapy',
                    ),
                    SizedBox(height: 20.h),
                    Text('*Years of Experience',
                        style: TextStyle(fontSize: 14.sp, color: kTextDark, fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    RegistrationTextField(
                      controller: _yearsController,
                      hint: '',
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 20.h),
                    Text('Licensing Authority',
                        style: TextStyle(fontSize: 14.sp, color: kTextDark, fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    RegistrationDropdownField<String>(
                      hint: 'If found',
                      value: selectedAuthority,
                      items: authorities,
                      onChanged: (v) => setState(() => selectedAuthority = v),
                    ),
                    SizedBox(height: 20.h),
                    Text('License Number',
                        style: TextStyle(fontSize: 14.sp, color: kTextDark, fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    RegistrationTextField(
                      controller: _licenseNumberController,
                      hint: 'If found',
                      prefixIcon: Icons.badge_outlined,
                    ),
                    SizedBox(height: 40.h),
                  ],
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
          MaterialPageRoute(builder: (_) => const TherapistRegistrationAvailabilityScreen()),
        ),
      ),
    );
  }
}
