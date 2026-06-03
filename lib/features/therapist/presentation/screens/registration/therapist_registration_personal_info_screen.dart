import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_education_screen.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

class TherapistRegistrationPersonalInfoScreen extends StatefulWidget {
  const TherapistRegistrationPersonalInfoScreen({super.key});

  @override
  State<TherapistRegistrationPersonalInfoScreen> createState() =>
      _TherapistRegistrationPersonalInfoScreenState();
}

class _TherapistRegistrationPersonalInfoScreenState
    extends State<TherapistRegistrationPersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();

  String? _selectedTitle;
  String? _selectedGender;
  String? _selectedDay;
  String? _selectedMonth;
  String? _selectedYear;
  String? _selectedNationality;
  String? _selectedCountry;

  final List<String> _titles = ['Specialist', 'Consultant', 'Therapist', 'Psychologist'];
  final List<String> _genders = ['Male', 'Female'];
  final List<String> _days = List.generate(31, (i) => (i + 1).toString());
  final List<String> _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  final List<String> _years = List.generate(
    70, (i) => (DateTime.now().year - i).toString(),
  );
  final List<String> _nationalities = ['Egyptian', 'Saudi', 'Emirati', 'Other'];
  final List<String> _countries = ['Egypt', 'Saudi Arabia', 'UAE', 'Other'];

  final List<Map<String, dynamic>> _languages = [
    {'name': 'Arabic', 'selected': true},
    {'name': 'English', 'selected': true},
    {'name': 'French', 'selected': false},
    {'name': 'Spanish', 'selected': false},
    {'name': 'German', 'selected': false},
    {'name': 'Other', 'selected': false},
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: Column(
          children: [
            const TherapistRegistrationHeader(
              currentStep: 1,
              title: 'Personal Info',
              titleIcon: Icons.person,
              mainTitle: 'Start your journey as a therapist',
              description: 'Create your account to help others and grow your professional impact.',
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
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Full Name
                        _buildLabel('FULL NAME *'),
                        SizedBox(height: 8.h),
                        _buildTextField(
                          controller: _fullNameController,
                          hintText: 'Dr. yasser abd elazize',
                        ),
                        SizedBox(height: 16.h),

                        // Title & Gender
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('TITLE *'),
                                  SizedBox(height: 8.h),
                                  _buildDropdown(
                                    value: _selectedTitle,
                                    hint: 'Specialist',
                                    items: _titles,
                                    onChanged: (val) => setState(() => _selectedTitle = val),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('GENDER *'),
                                  SizedBox(height: 8.h),
                                  _buildDropdown(
                                    value: _selectedGender,
                                    hint: 'Male',
                                    items: _genders,
                                    onChanged: (val) => setState(() => _selectedGender = val),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // User Name
                        _buildLabel('*User Name'),
                        SizedBox(height: 8.h),
                        _buildTextField(
                          controller: _usernameController,
                          hintText: 'Enter Username',
                        ),
                        SizedBox(height: 16.h),

                        // Email Address
                        _buildLabel('*Email Address'),
                        SizedBox(height: 8.h),
                        _buildTextField(
                          controller: _emailController,
                          hintText: 'Enter your email',
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 16.h),

                        // Mobile Number
                        _buildLabel('*Mobile Number'),
                        SizedBox(height: 8.h),
                        IntlPhoneField(
                          controller: _mobileController,
                          initialCountryCode: 'EG',
                          showCountryFlag: true,
                          style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 'Enter Mobile Number',
                            hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.textGrey),
                            contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: const BorderSide(color: AppColors.primary),
                            ),
                            counterText: '',
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Date of Birth
                        _buildLabel('DATE OF BIRTH *'),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            Expanded(
                              child: _buildSmallDropdown(
                                value: _selectedDay,
                                hint: 'Day',
                                items: _days,
                                onChanged: (val) => setState(() => _selectedDay = val),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: _buildSmallDropdown(
                                value: _selectedMonth,
                                hint: 'Month',
                                items: _months,
                                onChanged: (val) => setState(() => _selectedMonth = val),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: _buildSmallDropdown(
                                value: _selectedYear,
                                hint: 'Year',
                                items: _years,
                                onChanged: (val) => setState(() => _selectedYear = val),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // Nationality & Country
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('*Nationality'),
                                  SizedBox(height: 8.h),
                                  _buildDropdown(
                                    value: _selectedNationality,
                                    hint: 'Egyptian',
                                    items: _nationalities,
                                    prefixIcon: Icons.public,
                                    onChanged: (val) => setState(() => _selectedNationality = val),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('*Country of Residence'),
                                  SizedBox(height: 8.h),
                                  _buildDropdown(
                                    value: _selectedCountry,
                                    hint: 'Egypt',
                                    items: _countries,
                                    prefixIcon: Icons.location_on,
                                    onChanged: (val) => setState(() => _selectedCountry = val),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // Languages Spoken
                        Row(
                          children: [
                            const Icon(Icons.language, size: 18),
                            SizedBox(width: 8.w),
                            Text(
                              'Languages Spoken',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textDark,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Select all that apply to your practice',
                          style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey),
                        ),
                        SizedBox(height: 12.h),
                        Wrap(
                          spacing: 12.w,
                          runSpacing: 12.h,
                          children: _languages.asMap().entries.map((entry) {
                            final index = entry.key;
                            final lang = entry.value;
                            final isSelected = lang['selected'] as bool;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _languages[index]['selected'] = !isSelected;
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                  vertical: 12.h,
                                ),
                                decoration: BoxDecoration(
                                  gradient: isSelected
                                      ? const LinearGradient(
                                          colors: [
                                            Color(0xFF059669),
                                            Color(0xFF10B981),
                                          ],
                                        )
                                      : null,
                                  color: isSelected ? null : const Color(0xFFE2E8F0),
                                  borderRadius: BorderRadius.circular(25.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      lang['name'],
                                      style: TextStyle(
                                        color: isSelected ? Colors.white : AppColors.textDark,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    if (isSelected) ...[
                                      SizedBox(width: 6.w),
                                      const Icon(Icons.check, color: Colors.white, size: 16),
                                    ],
                                    if (lang['name'] == 'Other' && !isSelected) ...[
                                      SizedBox(width: 6.w),
                                      const Icon(Icons.add, size: 16, color: AppColors.textGrey),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: RegistrationBottomNavBar(
        onBack: () => Navigator.pop(context),
        onNext: () {
          if (_formKey.currentState!.validate()) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TherapistRegistrationEducationScreen()),
            );
          }
        },
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.successGreen,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    IconData? prefixIcon,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.textGrey),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppColors.textGrey, size: 20.w) : null,
        contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
      validator: (v) => (v == null || v.isEmpty) ? 'Required field' : null,
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    IconData? prefixIcon,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Row(
            children: [
              if (prefixIcon != null) ...[
                Icon(prefixIcon, color: AppColors.textGrey, size: 20.w),
                SizedBox(width: 8.w),
              ],
              Text(hint, style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey)),
            ],
          ),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildSmallDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(hint, style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey)),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: TextStyle(fontSize: 12.sp)))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
