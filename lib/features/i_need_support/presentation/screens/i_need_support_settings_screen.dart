import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';
import 'i_need_support_appearance_screen.dart';
import 'i_need_support_help_support_screen.dart';
import 'package:tabtaba/features/shared/presentation/screens/notifications_screen.dart';
import 'i_need_support_privacy_security_screen.dart';
import 'package:tabtaba/features/auth/presentation/screens/role_selection_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ الحل: استخدام Stack لوضع الخلفية خلف الـ Wrapper تماماً
    return Stack(
      children: [
        // الطبقة الأولى (الخلفية): التدرج اللوني
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: AppColors.verticalBackgroundGradient,
          ),
        ),

        // الطبقة الثانية (المحتوى): الـ Wrapper فوق الخلفية
        ResponsiveScreenWrapper(
          title: 'Settings',
          showAIButton: true,
          showBackButton: true,
          // ️ شيلنا خاصية backgroundColor لأنها مش موجودة في الـ Wrapper ومسببة الخطأ

          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(height: 20.h),
                _buildMenuItem(
                  context,
                  'Notification',
                  'Stay in the loop with the latest updates.',
                  Icons.notifications_outlined,
                  const NotificationsScreen(),
                ),
                _buildMenuItem(
                  context,
                  'Appearance',
                  'Personalize your experience.',
                  Icons.palette_outlined,
                  const AppearanceScreen(),
                ),
                _buildMenuItem(
                  context,
                  'Privacy & Security',
                  'Keep your account safe.',
                  Icons.shield_outlined,
                  const PrivacySecurityScreen(),
                ),
                _buildMenuItem(
                  context,
                  'Help & Support',
                  'Need help or feedback?',
                  Icons.help_outline,
                  const HelpSupportScreen(),
                ),
                const Spacer(),
                SizedBox(height: 20.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _showLogoutDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.logout, color: AppColors.white),
                        SizedBox(width: 10.w),
                        Text(
                          'Logout',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.white,
                          size: 16.w,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      Widget? navigateTo,
      ) {
    return GestureDetector(
      onTap: navigateTo != null
          ? () => Navigator.push(
        context,
        MaterialPageRoute(builder: (c) => navigateTo),
      )
          : null,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: Offset(0, 5.h),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: AppColors.successLight,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: AppColors.primaryDark),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: AppColors.textGrey, size: 18),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(
            'Log Out',
            style: TextStyle(fontSize: 21.sp, fontWeight: FontWeight.w700),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: TextStyle(color: AppColors.textMuted, fontSize: 16.sp),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: AppColors.success,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const RoleSelectionScreen(),
                  ),
                      (route) => false,
                );
              },
              child: Text(
                'Ok',
                style: TextStyle(
                  color: AppColors.success,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}