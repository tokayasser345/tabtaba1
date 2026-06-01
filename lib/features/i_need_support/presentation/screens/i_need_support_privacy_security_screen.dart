import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreenWrapper(
      showAIButton: true,
      showBackButton: true,
      title: 'Privacy & Security',
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Privacy & Security', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
            SizedBox(height: 8.h),
            Text('Your privacy and data security are important to us. We are committed to protecting your personal information and using it only to improve your experience on Tabtaba.', style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
            SizedBox(height: 30.h),
            _buildSection('How we use your data', 'We only collect the information necessary to create and link your account for easier use of Tabtaba. Your data is never shared.'),
            _buildSection('Data security', 'We use industry-standard security measures to protect your account and personal information from unauthorized access.'),
            _buildSection('Account safety', 'Keep your password private\nUse a strong password\nSign out from shared devices'),
            _buildSection('Notifications & emails', 'You can control what notifications and emails you receive from your account settings at any time.'),
            _buildSection('Need help?', 'If you have any questions or concerns about privacy or security, please contact our support team.'),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
        SizedBox(height: 8.h),
        Text(content, style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
        SizedBox(height: 20.h),
      ],
    );
  }
}