import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.verticalBackgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back, color: AppColors.primary, size: 22.sp),
                    ),
                    Text('Privacy Policy', style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Introduction', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      SizedBox(height: 8.h),
                      Text('Tabtaba values your privacy and is committed to protecting your personal data.', style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
                      SizedBox(height: 20.h),
                      Text('Information We Collect', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      SizedBox(height: 8.h),
                      Text('We collect information you provide directly to us, including when you create an account, use our services, or communicate with us.', style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
                      SizedBox(height: 20.h),
                      Text('How We Use Your Information', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      SizedBox(height: 8.h),
                      Text('We use the information we collect to provide, maintain, and improve our services, as well as to communicate with you about your account.', style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
                      SizedBox(height: 20.h),
                      Text('Data Security', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      SizedBox(height: 8.h),
                      Text('We implement appropriate technical and organizational measures to protect your personal data against unauthorized access or disclosure.', style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
                      SizedBox(height: 20.h),
                      Text('Contact Us', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      SizedBox(height: 8.h),
                      Text('If you have any questions about this Privacy Policy, please contact us at support@tabtaba.com', style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}