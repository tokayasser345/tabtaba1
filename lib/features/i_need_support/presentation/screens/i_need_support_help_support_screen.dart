import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreenWrapper(
      showAIButton: true,
      showBackButton: true,
      title: 'Help & Support',
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            _buildHelpCard(
              icon: Icons.help_outline,
              title: 'What is My Dashboard?',
              desc: '"My Dashboard" is your personal hub to track your progress, see your upcoming sessions, and access all your app features.',
            ),
            _buildHelpCard(
              icon: Icons.folder_open_outlined,
              title: 'How to Access My History?',
              desc: 'To view your activity history, go to the "History" section from your profile dashboard.',
            ),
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
            SizedBox(height: 20.h),
            Text('Still need help?', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primary)),
            SizedBox(height: 16.h),
            _buildContactInfo('support@tabtaba.com', Icons.email_outlined),
            SizedBox(height: 8.h),
            _buildContactInfo('+02 (800) TAPTAB', Icons.phone_outlined),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpCard({required IconData icon, required String title, required String desc}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(color: AppColors.successLight, borderRadius: BorderRadius.circular(12.r)),
            child: Icon(icon, color: AppColors.primary),
          ),
          SizedBox(height: 16.h),
          Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
          SizedBox(height: 8.h),
          Text(desc, style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
          SizedBox(height: 16.h),
          Divider(color: AppColors.greyBg),
          SizedBox(height: 8.h),
          Row(
            children: [
              Text('WAS THIS HELPFUL?', style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey, fontWeight: FontWeight.bold)),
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
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(color: AppColors.greyBg, borderRadius: BorderRadius.circular(20.r)),
      child: Text(label, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: AppColors.textGrey)),
    );
  }

  Widget _buildContactInfo(String text, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary),
        SizedBox(width: 12.w),
        Text(text, style: TextStyle(fontSize: 16.sp, color: AppColors.textDark)),
      ],
    );
  }
}