import 'package:country_code_picker_plus/country_code_picker_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Variables
  String _mobilePin = "";
  String? _selectedGender;
  String? _selectedMaritalStatus;
  DateTime? _selectedDate;
  bool _acceptedTerms = false;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_mobilePin.length < 10) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a valid mobile number')),
        );
        return;
      }

      // ✅ حفظ البيانات في الـ Provider
      /*
      context.read<UserProvider>().updateProfile(
        name: _nameController.text,
        email: _emailController.text,
        mobile: _mobilePin,
        gender: _selectedGender,
        maritalStatus: _selectedMaritalStatus,
        dob: _selectedDate,
      );
      */

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account Created Successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.h),

                  // Header Section
                  Text(
                    'Create your new\naccount',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDark,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Create an account to begin your journey towards better mental health.',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textGrey,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 30.h),

                  // Name Field
                  _buildLabel('User Name'),
                  _buildTextField(
                    controller: _nameController,
                    hint: 'Enter Username',
                    icon: Icons.person_outline,
                  ),
                  SizedBox(height: 16.h),

                  // Email Field
                  _buildLabel('Email Address'),
                  _buildTextField(
                    controller: _emailController,
                    hint: 'Enter your email',
                    icon: Icons.email_outlined,
                  ),
                  SizedBox(height: 16.h),

                  // Mobile Number (numeric input)
                  _buildLabel('Mobile Number'),
                  SizedBox(height: 8.h),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        // ✅ استخدام CountryCodePicker هنا
                        CountryCodePicker(
                          onChanged: (code) {
                            // يمكنك حفظ كود الدولة هنا إذا أردت استخدامه لاحقاً
                            // print(code.dialCode);
                          },
                          // إعدادات الشكل لتطابق التصميم
                          initialSelection: 'EG', // مصر كافتراضي
                          favorite: ['+20', 'EG'],
                          showCountryOnly: false,
                          showOnlyCountryWhenClosed: false,
                          alignLeft: false,
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                          // تنسيق الصندوق الداخلي ليبدو كجزء من الحقل
                          boxDecoration: BoxDecoration(
                            border: Border(right: BorderSide(color: Colors.grey.shade200)),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12.r),
                              bottomLeft: Radius.circular(12.r),
                            ),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                        ),

                        // الجزء الخاص بالكتابة
                        Expanded(
                          child: TextFormField(
                            keyboardType: TextInputType.phone,
                            maxLength: 11,
                            onChanged: (v) => _mobilePin = v,
                            validator: (v) =>
                            (v == null || v.trim().length < 10) ? 'Enter valid mobile' : null,
                            decoration: InputDecoration(
                              hintText: 'Enter Mobile Number',
                              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
                              counterText: "", // إخفاء عداد الأرقام
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Password Fields
                  _buildLabel('Password'),
                  _buildTextField(
                    controller: _passwordController,
                    hint: '••••••••••••',
                    isPassword: true,
                    icon: Icons.lock_outline,
                  ),
                  SizedBox(height: 16.h),

                  _buildLabel('Confirm Password'),
                  _buildTextField(
                    controller: _confirmPasswordController,
                    hint: '••••••••••••',
                    isPassword: true,
                    icon: Icons.lock_outline,
                  ),
                  SizedBox(height: 24.h),

                  // Date of Birth
                  _buildLabel('Date of Birth'),
                  GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _selectedDate == null
                                ? 'mm/dd/yyyy'
                                : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                            style: TextStyle(
                              color: _selectedDate == null
                                  ? Colors.grey
                                  : AppColors.textDark,
                              fontSize: 14.sp,
                            ),
                          ),
                          Icon(
                            Icons.calendar_today_outlined,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Gender Dropdown
                  _buildLabel('Gender'),
                  _buildDropdown(
                    value: _selectedGender,
                    hint: 'Select Gender',
                    items: ['Male', 'Female'],
                    onChanged: (val) => setState(() => _selectedGender = val),
                  ),
                  SizedBox(height: 16.h),

                  // Marital Status Dropdown
                  _buildLabel('Marital Status'),
                  _buildDropdown(
                    value: _selectedMaritalStatus,
                    hint: 'Select Marital Status',
                    items: ['Single', 'Married', 'Divorced'],
                    onChanged: (val) =>
                        setState(() => _selectedMaritalStatus = val),
                  ),
                  SizedBox(height: 30.h),

                  // Terms Checkbox
                  Row(
                    children: [
                      Checkbox(
                        value: _acceptedTerms,
                        activeColor: AppColors.primary,
                        onChanged: (v) => setState(() => _acceptedTerms = v ?? false),
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            text: 'I Agree with ',
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: 12.sp,
                            ),
                            children: [
                              TextSpan(
                                text: 'Terms of Service',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                              TextSpan(text: ' and '),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),

                  // Continue Button
                  SizedBox(
                    width: double.infinity,
                    height: 55.h,
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        elevation: 5,
                        shadowColor: AppColors.primary.withOpacity(0.4),
                      ),
                      child: Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.sp,
          color: AppColors.primaryDark,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    IconData? icon,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
          prefixIcon: icon != null
              ? Icon(icon, color: AppColors.primary.withOpacity(0.7))
              : null,
          suffixIcon: isPassword
              ? Icon(Icons.visibility_off_outlined, color: Colors.grey)
              : null,
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(12.r),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hint,
            style: TextStyle(color: Colors.grey.shade400, fontSize: 14.sp),
          ),
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          items: items.map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
