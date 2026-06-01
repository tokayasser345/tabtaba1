import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _sessionReminders = true;
  bool _moodTracking = true;
  bool _therapistMessages = true;
  bool _newContent = true;
  bool _personalizedTips = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true, // ✅ مهم جداً عشان الـ gradient يظهر ورا الـ AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent, // ✅ شفاف
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textDark, size: 24.w),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Text(
              'Notifications',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8.w),
            Icon(Icons.notifications_none, color: AppColors.successGreen, size: 24.w),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: SafeArea( // ✅ SafeArea هنا عشان المحتوى ميروحش ورا الـ AppBar
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  children: [
                    _buildNotificationCard(
                      icon: Icons.event_note,
                      iconBgColor: const Color(0xFFDCFCE7),
                      iconColor: const Color(0xFF166534),
                      title: 'Session Reminders',
                      subtitle: 'Get notified about your upcoming therapy sessions.',
                      value: _sessionReminders,
                      onChanged: (val) => setState(() => _sessionReminders = val),
                    ),
                    SizedBox(height: 16.h),
                    _buildNotificationCard(
                      icon: Icons.sentiment_satisfied_alt_outlined,
                      iconBgColor: const Color(0xFFE2E8F0),
                      iconColor: const Color(0xFF475569),
                      title: 'Mood Tracking Updates',
                      subtitle: 'Receive reminders to log your mood and track your progress.',
                      value: _moodTracking,
                      onChanged: (val) => setState(() => _moodTracking = val),
                    ),
                    SizedBox(height: 16.h),
                    _buildNotificationCard(
                      icon: Icons.chat_bubble_outline_rounded,
                      iconBgColor: const Color(0xFFDCFCE7),
                      iconColor: const Color(0xFF166534),
                      title: 'Therapist Messages',
                      subtitle: 'Get notified when your therapist sends you a message.',
                      value: _therapistMessages,
                      onChanged: (val) => setState(() => _therapistMessages = val),
                    ),
                    SizedBox(height: 16.h),
                    _buildNotificationCard(
                      icon: Icons.menu_book_outlined,
                      iconBgColor: const Color(0xFFE2E8F0),
                      iconColor: const Color(0xFF475569),
                      title: 'New Content Alerts',
                      subtitle: 'Stay updated with new articles and videos in your Knowledge Zone.',
                      value: _newContent,
                      onChanged: (val) => setState(() => _newContent = val),
                    ),
                    SizedBox(height: 16.h),
                    _buildNotificationCard(
                      icon: Icons.psychology_outlined,
                      iconBgColor: const Color(0xFFE2E8F0),
                      iconColor: const Color(0xFF475569),
                      title: 'Personalized Tips',
                      subtitle: 'Get mental health tips and recommendations tailored for you.',
                      value: _personalizedTips,
                      onChanged: (val) => setState(() => _personalizedTips = val),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 24.w),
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
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: AppColors.white,
              activeTrackColor: const Color(0xFF166534),
              inactiveThumbColor: AppColors.white,
              inactiveTrackColor: const Color(0xFFE2E8F0),
            ),
          ),
        ],
      ),
    );
  }
}