import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ الحل: استخدام Stack لوضع الخلفية المتدرجة خلف الـ Wrapper
    return Stack(
      children: [
        // الطبقة الأولى: الخلفية المتدرجة
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: AppColors.verticalBackgroundGradient,
          ),
        ),

        // الطبقة الثانية: المحتوى والـ Wrapper
        ResponsiveScreenWrapper(
          showAIButton: true,
          showBackButton: true,
          title: 'Help & Support',

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                SizedBox(height: 20.h),

                _buildHelpCard(
                  icon: Icons.menu_book_outlined,
                  title: 'How to Use the Knowledge Zone?',
                  desc: 'The Knowledge Zone contains articles and videos about mental health topics.',
                ),

                _buildHelpCard(
                  icon: Icons.chat_bubble_outline,
                  title: 'How to Message My Therapist?',
                  desc: 'You can send and receive messages from your therapist through the "Messages" tab.',
                ),

                SizedBox(height: 30.h),

                // Still need help section
                Text(
                    'Still need help?',
                    style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary
                    )
                ),
                SizedBox(height: 20.h),

                _buildContactInfo('support@tabtaba.com', Icons.email_outlined),
                SizedBox(height: 12.h),
                _buildContactInfo('+02 (800) TAPTAB', Icons.phone_outlined),

                SizedBox(height: 40.h), // مساحة إضافية في الأسفل
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHelpCard({required IconData icon, required String title, required String desc}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white, // خلفية بيضاء للكارت
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // أيقونة الكارت الملونة
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
                color: AppColors.successLight, // خلفية فاتحة للأيقونة
                borderRadius: BorderRadius.circular(12.r)
            ),
            child: Icon(icon, color: AppColors.primary, size: 24.w),
          ),
          SizedBox(height: 16.h),

          Text(
              title,
              style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark
              )
          ),
          SizedBox(height: 8.h),

          Text(
              desc,
              style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textGrey,
                  height: 1.5
              )
          ),

          SizedBox(height: 20.h),
          Divider(color: AppColors.greyBg, thickness: 1),
          SizedBox(height: 12.h),

          Row(
            children: [
              Text(
                  'WAS THIS HELPFUL?',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5
                  )
              ),
              const Spacer(),
              _buildFeedbackButton('Yes'),
              SizedBox(width: 8.w),
              _buildFeedbackButton('No'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackButton(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
          color: AppColors.greyBg,
          borderRadius: BorderRadius.circular(20.r)
      ),
      child: Text(
          label,
          style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textGrey
          )
      ),
    );
  }

  Widget _buildContactInfo(String text, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center, // توسيط معلومات الاتصال
      children: [
        Icon(icon, color: AppColors.primary, size: 20.w),
        SizedBox(width: 12.w),
        Text(
            text,
            style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.textDark,
                fontWeight: FontWeight.w500
            )
        ),
      ],
    );
  }
}