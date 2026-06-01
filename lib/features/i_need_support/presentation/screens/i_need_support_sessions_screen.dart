import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';

class PatientSessionsScreen extends StatelessWidget {
  const PatientSessionsScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreenWrapper(
      showAIButton: true,
      body: Column(
        children: [
          Image.asset(
            'assets/logo/logo.png',
            height: 142.h,
            filterQuality: FilterQuality.high,
            isAntiAlias: true,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Upcoming', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                  SizedBox(height: 12.h),
                  _PatientSessionCard(name: 'Dr. yasser abd elazize', date: 'Mon, Oct 23 • 10:30 AM', type: 'Video Call', tag: 'Today'),
                  SizedBox(height: 20.h),
                  Text('Past Sessions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                  SizedBox(height: 12.h),
                  _PatientSessionCard(name: 'Dr. yasser abd elazize', date: 'Fri, Oct 20 • 02:00 PM', type: 'Chat Session', tag: 'Completed'),
                  SizedBox(height: 10.h),
                  _PatientSessionCard(name: 'Dr. yasser abd elazize', date: 'Mon, Oct 16 • 10:30 AM', type: 'Video Call', tag: 'Completed'),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: hideBottomNav ? null : buildBottomNav(context, 2, isTherapist: false),
    );
  }
}

class _PatientSessionCard extends StatelessWidget {
  final String name;
  final String date;
  final String type;
  final String tag;

  const _PatientSessionCard({required this.name, required this.date, required this.type, required this.tag});

  @override
  Widget build(BuildContext context) {
    final isCompleted = tag == 'Completed';
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.textDark.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 10))]),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: isCompleted ? AppColors.greyBg : AppColors.infoLight, borderRadius: BorderRadius.circular(12)),
            child: Icon(isCompleted ? Icons.videocam_off : Icons.videocam, color: isCompleted ? AppColors.textGrey : AppColors.blue),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 4),
                Text(date, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
                const SizedBox(height: 4),
                Text(type, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: isCompleted ? AppColors.greyBg : AppColors.successLight, borderRadius: BorderRadius.circular(20)),
            child: Text(tag, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: isCompleted ? AppColors.textGrey : AppColors.primary)),
          ),
        ],
      ),
    );
  }
}