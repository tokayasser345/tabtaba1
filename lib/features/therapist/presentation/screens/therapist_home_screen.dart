import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

// SCREEN 6: Therapist Home / Dashboard
// ═══════════════════════════════════════════════════════════════════════════
class TherapistHomeScreen extends StatefulWidget {
  const TherapistHomeScreen({
    super.key,
    this.hideBottomNav = false,
    this.onOpenScheduleTab,
  });

  final bool hideBottomNav;
  final VoidCallback? onOpenScheduleTab;

  @override
  State<TherapistHomeScreen> createState() => _TherapistHomeScreenState();
}

class _TherapistHomeScreenState extends State<TherapistHomeScreen> {
  DateTime? _lastBackPressed;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;
        final now = DateTime.now();
        if (_lastBackPressed == null ||
            now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
          _lastBackPressed = now;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Press back again to exit the app')),
          );
          return;
        }
        Navigator.of(context).pop();
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.verticalBackgroundGradient,
          ),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          children: [
                            ClipOval(
                              child: Image.asset(
                                AppAssets.doctorProfile,
                                width: 44.w,
                                height: 44.w,
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                                isAntiAlias: true,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  width: 44.w,
                                  height: 44.w,
                                  color: AppColors.primaryLight,
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.person,
                                    color: AppColors.primary,
                                    size: 24.w,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Text(
                              'Tabtaba',
                              style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: Icon(
                                Icons.notifications_outlined,
                                color: AppColors.textDark,
                                size: 24.w,
                              ),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => const NotificationsScreen(),
                                ),
                              ),
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints(
                                minWidth: 40.w,
                                minHeight: 40.w,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          'Welcome back,\nDr. yasser 👋',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'You have 4 sessions remaining today.',
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 13.sp,
                          ),
                        ),
                        SizedBox(height: 20.h),

                        // Earnings card
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(24.w),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.greenGradientStart,
                                AppColors.greenGradientEnd,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Earnings',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                '5,400 EGP',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 32.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.trending_up,
                                      color: Colors.white,
                                      size: 14.w,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      '12% from last week',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Stats row
                        Row(
                          children: [
                            _StatCard(
                              icon: Icons.calendar_today,
                              label: 'SESSIONS',
                              value: '12',
                              color: AppColors.primaryLight,
                            ),
                            SizedBox(width: 12.w),
                            _StatCard(
                              icon: Icons.star,
                              label: 'RATING',
                              value: '4.9',
                              color: AppColors.starYellow,
                              iconColor: AppColors.orange,
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),

                        // Quick Actions
                        Text(
                          'Quick Actions',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute<void>(
                                    builder: (_) => const ActiveSessionScreen(patientName: '', sessionTitle: '',),
                                  ),
                                ),
                                child: Container(
                                  height: 50.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(30.r),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.play_circle_outline,
                                        color: Colors.white,
                                        size: 20.w,
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        'Start Session',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  if (widget.onOpenScheduleTab != null) {
                                    widget.onOpenScheduleTab!();
                                  } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute<void>(
                                        builder: (_) =>
                                            const TherapistScheduleScreen(),
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  height: 50.h,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.primary,
                                    ),
                                    borderRadius: BorderRadius.circular(30.r),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.calendar_month,
                                        color: AppColors.primary,
                                        size: 20.w,
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        'Schedule',
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),

                        // Today's Sessions
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Today's Sessions",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                if (widget.onOpenScheduleTab != null) {
                                  widget.onOpenScheduleTab!();
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const TherapistScheduleScreen(),
                                    ),
                                  );
                                }
                              },
                              child: Text(
                                'See all',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 13.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        const _SessionCard(
                          time: '5:00 PM',
                          name: 'Anxiety Case',
                          patient: 'Sarah K.',
                        ),
                        SizedBox(height: 10.h),
                        const _SessionCard(
                          time: '7:00 PM',
                          name: 'Follow-up',
                          patient: 'Mohamed J.',
                        ),
                      ],
                    ),
                  ),
                ),
                if (!widget.hideBottomNav) buildBottomNav(context, 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color? iconColor;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(
                icon,
                color: iconColor ?? AppColors.primary,
                size: 18.w,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              label,
              style: TextStyle(
                color: AppColors.textGrey,
                fontSize: 11.sp,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final String time;
  final String name;
  final String patient;

  const _SessionCard({
    required this.time,
    required this.name,
    required this.patient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time.split(' ')[0],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  fontSize: 14.sp,
                ),
              ),
              Text(
                time.split(' ')[1],
                style: TextStyle(color: AppColors.textGrey, fontSize: 12.sp),
              ),
            ],
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                    fontSize: 14.sp,
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: 12.w,
                      color: AppColors.textGrey,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      patient,
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.videocam, color: Colors.white, size: 16.w),
          ),
        ],
      ),
    );
  }
}
