import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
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
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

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
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _handleRegister() async {
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please agree to terms')));
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    setState(() => _isLoading = true);

    try {
      final result = await _authService.registerPatient(
        fullName: _fullNameController.text.trim(),
        lName: _lNameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _fullPhoneNumber,
        password: _passwordController.text,
        gender: _selectedGender ?? 'Male',
        dateOfBirth: _selectedDate != null
            ? ApiDateFormatter.toIso8601Utc(_selectedDate!)
            : '',
        maritalStatus: 'Single',
      );

      if (!mounted) return;

      if (result['success'] == true) {
        final registerResponse = result['registerResponse'] as RegisterResponse?;
        
        // AUTO-LOGIN FALLBACK (Requirement 3.2): If 200 OK but null tokens, trigger login.
        if (registerResponse == null || !registerResponse.hasTokens) {
          final loginResult = await _authService.login(
            email: request.email,
            password: request.password,
            agreeToTerms: true,
          );
          if (loginResult['success'] == true) {
            AuthRouter.navigateForRole(context, loginResult['role']);
            return;
          }
        } else {
          AuthRouter.navigateForRole(context, registerResponse.role);
          return;
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result['message'] ?? 'Registration failed')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.verticalBackgroundGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Create Account', style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, color: AppColors.primary)),
                SizedBox(height: 32.h),
                _buildLabel('First Name'),
                _buildTextField(_fullNameController, 'Enter first name', Icons.person_outline),
                SizedBox(height: 16.h),
                _buildLabel('Last Name'),
                _buildTextField(_lNameController, 'Enter last name', Icons.person_outline),
                SizedBox(height: 16.h),
                _buildLabel('Email'),
                _buildTextField(_emailController, 'Enter email', Icons.email_outlined, keyboardType: TextInputType.emailAddress),
                SizedBox(height: 16.h),
                _buildLabel('Phone'),
                IntlPhoneField(
                  initialCountryCode: 'EG',
                  decoration: _inputDecoration('Phone number'),
                  onChanged: (phone) => _fullPhoneNumber = phone.completeNumber,
                ),
                SizedBox(height: 16.h),
                _buildLabel('Password'),
                _buildPasswordField(_passwordController, '••••••••', _obscurePassword, () => setState(() => _obscurePassword = !_obscurePassword)),
                SizedBox(height: 16.h),
                _buildLabel('Confirm Password'),
                _buildPasswordField(_confirmPasswordController, '••••••••', _obscureConfirmPassword, () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword)),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    Checkbox(value: _agreeToTerms, onChanged: (v) => setState(() => _agreeToTerms = v ?? false), activeColor: AppColors.primary),
                    const Expanded(child: Text('I agree to the Terms and Privacy Policy')),
                  ],
                ),
                SizedBox(height: 32.h),
                SizedBox(
                  width: double.infinity, height: 56.h,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleRegister,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r))),
                    child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Sign Up', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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

  Widget _buildLabel(String text) => Padding(padding: EdgeInsets.only(bottom: 8.h), child: Text(text, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)));
  
  Widget _buildTextField(TextEditingController controller, String hint, IconData icon, {TextInputType? keyboardType}) =>
    TextField(controller: controller, keyboardType: keyboardType, decoration: _inputDecoration(hint, icon));

  Widget _buildPasswordField(TextEditingController controller, String hint, bool obscure, VoidCallback onToggle) =>
    TextField(
      controller: controller, obscureText: obscure,
      decoration: _inputDecoration(hint, Icons.lock_outline).copyWith(
        suffixIcon: IconButton(icon: Icon(obscure ? Icons.visibility_off : Icons.visibility, color: AppColors.textGrey), onPressed: onToggle),
      ),
    );

  InputDecoration _inputDecoration(String hint, [IconData? icon]) => InputDecoration(
    hintText: hint, prefixIcon: icon != null ? Icon(icon, color: AppColors.textGrey) : null,
    filled: true, fillColor: Colors.white, contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: const BorderSide(color: AppColors.border)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: const BorderSide(color: AppColors.border)),
  );
}
