import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
// import 'package:tabtaba/core/widgets/shared_widgets.dart'; // تأكد من وجود GreenButton أو استخدم ElevatedButton أدناه
import 'package:tabtaba/core/routes/auth_router.dart';
import 'package:tabtaba/core/utils/date_formatter.dart';
import 'package:tabtaba/features/auth/data/models/register_patient_request.dart';
import 'package:tabtaba/features/auth/data/models/register_response.dart';
import 'package:tabtaba/features/auth/data/services/auth_service.dart';
import 'package:tabtaba/features/auth/presentation/screens/login_screen.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _authService = AuthService();
  bool _isLoading = false;

  // Controllers
  final _fullNameController = TextEditingController();
  final _lNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // State Variables
  String _fullPhoneNumber = '';
  DateTime? _selectedDate;
  String? _selectedGender;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeToTerms = false;

  final List<String> _genders = ['Male', 'Female'];

  @override
  void dispose() {
    _fullNameController.dispose();
    _lNameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(colorScheme: ColorScheme.light(primary: AppColors.primary)),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _handleRegister() async {
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to the Terms of Service')),
      );
      return;
    }

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email and password')),
      );
      return;
    }

    if (password != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final request = RegisterPatientRequest(
        fullName: _fullNameController.text.trim(),
        lName: _lNameController.text.trim(),
        email: email,
        phone: _fullPhoneNumber,
        password: password,
        gender: _selectedGender ?? 'Male',
        dateOfBirth: _selectedDate != null
            ? ApiDateFormatter.toIso8601Utc(_selectedDate!)
            : '',
        maritalStatus: 'Single',
      );

      final result = await _authService.registerPatient(request);

      if (!mounted) return;

      if (result['success'] != true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result['message'] as String? ?? 'Registration failed',
            ),
          ),
        );
        return;
      }

      final data = result['data'];
      final registerResponse = result['registerResponse'] as RegisterResponse?;

      final accessToken = _readToken(
        data is Map<String, dynamic> ? data : null,
        registerResponse?.accessToken,
        const ['accessToken', 'AccessToken', 'Token', 'token'],
      );
      final refreshToken = _readToken(
        data is Map<String, dynamic> ? data : null,
        registerResponse?.refreshToken,
        const ['refreshToken', 'RefreshToken'],
      );

      final hasTokens = accessToken != null && refreshToken != null;

      if (hasTokens) {
        final role = registerResponse?.role ?? await _authService.getUserRole();
        _navigateAfterAuth(role);
        return;
      }

      // API returned 200 but no tokens — try auto-login with the same credentials.
      final loginResult = await _authService.login(
        email: email,
        password: password,
        agreeToTerms: true,
      );

      if (!mounted) return;

      if (loginResult['success'] == true) {
        final role = loginResult['role'] as String?;
        _navigateAfterAuth(role);
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created! Please login.')),
      );
      _navigateToLogin();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String? _readToken(
    Map<String, dynamic>? data,
    String? fromModel,
    List<String> keys,
  ) {
    if (fromModel != null && fromModel.isNotEmpty) return fromModel;
    if (data == null) return null;
    for (final key in keys) {
      final value = data[key];
      if (value is String && value.isNotEmpty) return value;
    }
    return null;
  }

  void _navigateAfterAuth(String? role) {
    AuthRouter.navigateForRole(context, role);
  }

  void _navigateToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.verticalBackgroundGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Text(
                    'Create your new\naccount',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      height: 1.2,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Center(
                  child: Text(
                    'Create an account to begin your journey towards\nbetter mental health.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.4),
                  ),
                ),
                SizedBox(height: 30.h),

                // Name Fields
                _buildLabel('Full Name'),
                _buildTextField(controller: _fullNameController, hintText: 'Enter First Name', prefixIcon: Icons.person_outline),
                SizedBox(height: 16.h),

                _buildLabel('Last Name'),
                _buildTextField(controller: _lNameController, hintText: 'Enter Last Name', prefixIcon: Icons.person_2_outlined),
                SizedBox(height: 16.h),

                // Email & Username
                _buildLabel('Email Address'),
                _buildTextField(controller: _emailController, hintText: 'Enter your email', prefixIcon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),
                SizedBox(height: 16.h),

                _buildLabel('User Name'),
                _buildTextField(controller: _usernameController, hintText: 'Enter Username', prefixIcon: Icons.account_circle_outlined),
                SizedBox(height: 16.h),

                // Mobile Number
                _buildLabel('Mobile Number'),
                IntlPhoneField(
                  controller: _mobileController,
                  initialCountryCode: 'EG',
                  decoration: InputDecoration(
                    filled: true, fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: AppColors.primary, width: 2)),
                  ),
                  onChanged: (phone) => _fullPhoneNumber = phone.completeNumber,
                ),
                SizedBox(height: 16.h),

                // Date of Birth & Gender (Row)

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r)),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedGender,
                      hint: Text('Select Gender', style: TextStyle(color: AppColors.textGrey)),
                      isExpanded: true,
                      items: _genders.map((String value) {
                        return DropdownMenuItem<String>(value: value, child: Text(value));
                      }).toList(),
                      onChanged: (newValue) => setState(() => _selectedGender = newValue),
                    ),
                  ),
                ),

                SizedBox(height: 16.h),

// ✅ Date of Birth Field (Second - Below Gender)
                _buildLabel('Date of Birth'),
                GestureDetector(
                  onTap: () => _selectDate(context),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r)),
                    child: Row(children: [
                      Icon(Icons.calendar_today_outlined, color: AppColors.textGrey, size: 20.w),
                      SizedBox(width: 10.w),
                      Text(
                        _selectedDate != null ? DateFormat('dd/MM/yyyy').format(_selectedDate!) : 'mm/dd/yyyy',
                        style: TextStyle(color: _selectedDate != null ? AppColors.textDark : AppColors.textGrey),
                      ),
                    ]),
                  ),
                ),
                SizedBox(height: 16.h),

                // Passwords
                _buildLabel('Password'),
                _buildPasswordField(controller: _passwordController, obscureText: _obscurePassword, onToggle: () => setState(() => _obscurePassword = !_obscurePassword)),
                SizedBox(height: 16.h),

                _buildLabel('Confirm Password'),
                _buildPasswordField(controller: _confirmPasswordController, obscureText: _obscureConfirmPassword, onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword)),
                SizedBox(height: 24.h),

                // Terms Checkbox
                Row(
                  children: [
                    Checkbox(value: _agreeToTerms, onChanged: (val) => setState(() => _agreeToTerms = val ?? false), activeColor: AppColors.primary),
                    Expanded(child: RichText(text: TextSpan(children: [
                      TextSpan(text: 'I Agree with ', style: TextStyle(color: AppColors.textDark, fontSize: 12.sp)),
                      TextSpan(text: 'Terms of Service ', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12.sp)),
                      TextSpan(text: 'and ', style: TextStyle(color: AppColors.textDark, fontSize: 12.sp)),
                      TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12.sp)),
                    ]))),
                  ],
                ),
                SizedBox(height: 30.h),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 54.h,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleRegister,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)), elevation: 0),
                    child: _isLoading
                        ? SizedBox(height: 20.w, width: 20.w, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : Text('Continue', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.sp)),
                  ),
                ),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) => Padding(padding: EdgeInsets.only(bottom: 8.h), child: Text(text, style: TextStyle(fontSize: 14.sp, color: AppColors.textDark, fontWeight: FontWeight.w600)));

  Widget _buildTextField({required TextEditingController controller, required String hintText, required IconData prefixIcon, TextInputType? keyboardType}) {
    return TextFormField(
      controller: controller, keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true, fillColor: Colors.white, hintText: hintText,
        prefixIcon: Icon(prefixIcon, color: AppColors.textGrey, size: 20.w),
        contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: AppColors.primary, width: 2)),
      ),
    );
  }

  Widget _buildPasswordField({required TextEditingController controller, required bool obscureText, required VoidCallback onToggle}) {
    return TextFormField(
      controller: controller, obscureText: obscureText,
      decoration: InputDecoration(
        filled: true, fillColor: Colors.white, hintText: '••••••••••',
        prefixIcon: Icon(Icons.lock_outline, color: AppColors.textGrey, size: 20.w),
        suffixIcon: IconButton(icon: Icon(obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: AppColors.textGrey, size: 20.w), onPressed: onToggle),
        contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide(color: AppColors.primary, width: 2)),
      ),
    );
  }
}