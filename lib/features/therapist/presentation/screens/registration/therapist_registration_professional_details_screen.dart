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
  void dispose() {
    _specController.dispose();
    _yearsController.dispose();
    _licenseNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: Column(
          children: [
            const TherapistRegistrationHeader(
              currentStep: 3,
              title: 'Professional Registration',
              titleIcon: Icons.work_outline,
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
          MaterialPageRoute(builder: (_) => const TherapistRegistrationAvailabilityScreen()),
        ),
      ),
    );
  }
}
