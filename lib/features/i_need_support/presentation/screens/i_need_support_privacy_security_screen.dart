import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // الطبقة الأولى: الخلفية المتدرجة (Gradient)
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: AppColors.verticalBackgroundGradient,
          ),
        ),

        // الطبقة الثانية: المحتوى
        ResponsiveScreenWrapper(
          showAIButton: true,
          showBackButton: true,
          title: 'Privacy & Security',
          // إضافة أيقونة الدرع بجانب العنوان إذا كنت ترغب في ذلك (اختياري)
          // actions: [Icon(Icons.shield_outlined, color: AppColors.primary)],

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Intro Text
                Text(
                  'Privacy & Security',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Your privacy and data security are important to us. We are committed to protecting your personal information and using it only to improve your experience on tabtaba.',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textGrey,
                    height: 1.5,
                  ),
                ),

                SizedBox(height: 30.h),

                // Section 1: How we use your data
                _buildInfoSection(
                  'How we use your data',
                  'We only collect the information necessary to create and link your account for easier use of Tabtaba. Your data is never shared.',
                ),

                // Section 2: Data security
                _buildInfoSection(
                  'Data security',
                  'We use industry-standard security measures to protect your account and personal information from unauthorized access.',
                ),

                // Section 3: Account safety (With bullet points style)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Account safety',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    _buildBulletPoint('Keep your password private'),
                    _buildBulletPoint('Use a strong password'),
                    _buildBulletPoint('Sign out from shared devices'),
                  ],
                ),
                SizedBox(height: 24.h),

                // Section 4: Notifications & emails
                _buildInfoSection(
                  'Notifications & emails',
                  'You can control what notifications and emails you receive from your account settings at any time.',
                ),

                // Section 5: Need help?
                _buildInfoSection(
                  'Need help?',
                  'If you have any questions or concerns about privacy or security, please contact our support team.',
                ),

                SizedBox(height: 40.h), // مساحة إضافية في الأسفل
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Widget للأقسام العادية (عنوان + نص)
  Widget _buildInfoSection(String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            content,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textGrey,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // Widget للنقاط المنقطة (Bullet Points)
  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '• ',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textGrey,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textGrey,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}