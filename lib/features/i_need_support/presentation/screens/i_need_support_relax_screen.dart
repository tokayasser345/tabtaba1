import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';
import 'i_need_support_journal_screen.dart';
import 'i_need_support_session_detail_screen.dart';

class RelaxScreen extends StatelessWidget {
  const RelaxScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  Widget build(BuildContext context) {
    final activities = [
      {
        'icon': Icons.air,
        'title': 'Box\nBreathing',
        'duration': '5 min session',
        'iconColor': AppColors.primary,
        'iconBg': AppColors.successLight,
      },
      {
        'icon': Icons.self_improvement,
        'title': 'Self-Compassion Meditation',
        'duration': '10 min session',
        'iconColor': AppColors.blue,
        'iconBg': AppColors.infoLight,
      },
      {
        'icon': Icons.headphones,
        'title': 'Calm Nature Sounds',
        'duration': '20 min session',
        'iconColor': AppColors.orange,
        'iconBg': AppColors.alertYellow,
      },
      {
        'icon': Icons.edit_note,
        'title': 'Daily\nJournal',
        'duration': 'Open entry',
        'iconColor': const Color(0xFF42A5F5),
        'iconBg': AppColors.infoLight,
      },
    ];

    return ResponsiveScreenWrapper(
      showAIButton: true,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10.w),
            child: Image.asset(
              'assets/logo/logo.png',
              height: 142.h,
              filterQuality: FilterQuality.high,
              isAntiAlias: true,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Column(
                children: List.generate(
                  activities.length,
                  (index) => Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _buildActivityCard(
                      context,
                      icon: activities[index]['icon'] as IconData,
                      title: activities[index]['title'] as String,
                      duration: activities[index]['duration'] as String,
                      iconColor: activities[index]['iconColor'] as Color,
                      iconBg: activities[index]['iconBg'] as Color,
                      isJournal: index == 3,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: hideBottomNav
          ? null
          : buildBottomNav(context, 4, isTherapist: false),
    );
  }

  Widget _buildActivityCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String duration,
    required Color iconColor,
    required Color iconBg,
    required bool isJournal,
  }) {
    return GestureDetector(
      onTap: () {
        if (isJournal) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const JournalScreen()),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SessionDetailScreen(
                title: title,
                duration: duration,
                icon: icon,
              ),
            ),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(48.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.textDark.withValues(alpha: 0.05),
              blurRadius: 20.r,
              offset: Offset(0, 10.h),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(icon, color: iconColor, size: 32.w),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        isJournal ? Icons.edit_note : Icons.access_time,
                        size: 14.w,
                        color: AppColors.textGrey,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        duration,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(bottom: 10,left: 25,right: 25,top: 10),
              decoration: BoxDecoration(
                color: AppColors.successLight,
                borderRadius: BorderRadius.circular(9999.r),
              ),
              child: Text(
                'Start \n Now',
                style: TextStyle(
                  color: Color(0xff006B55),
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
