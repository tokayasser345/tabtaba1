import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_get_ready_screen.dart';

class SessionsHomeScreen extends StatelessWidget {
  const SessionsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F6),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Logo
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  children: [
                    Image.asset(
                      AppAssets.logo,
                      height: 60.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Tabtaba',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.successGreen,
                      ),
                    ),
                  ],
                ),
              ),

              // Monthly Journey Card
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF064E3B), Color(0xFF2D8A5E), Color(0xFFA5D6A7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Monthly Journey',
                              style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'March Path to Wellbeing',
                              style: TextStyle(color: Colors.white70, fontSize: 13.sp),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '50%',
                              style: TextStyle(color: Colors.white, fontSize: 32.sp, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'PROGRESS',
                              style: TextStyle(color: Colors.white70, fontSize: 11.sp, fontWeight: FontWeight.w600, letterSpacing: 1),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Session Steps
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE8F5E9), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24.r),
                    bottomRight: Radius.circular(24.r),
                  ),
                ),
                child: const Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _SessionStep(number: 1, date: 'Mar 04', status: 'completed'),
                        _SessionStep(number: 2, date: 'Mar 12', status: 'completed'),
                        _SessionStep(number: 3, date: 'Scheduled', status: 'current'),
                        _SessionStep(number: 4, date: 'TBD', status: 'locked'),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              // Today's Session Card
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Green gradient decoration
                    Positioned(
                      top: -30.h,
                      right: -30.w,
                      child: Container(
                        width: 150.w,
                        height: 150.w,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFA5D6A7), Color(0xFFE8F5E9)],
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: AppColors.successGreen.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            "TODAY'S SESSION",
                            style: TextStyle(
                              color: AppColors.successGreen,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'Dr. Emily',
                          style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                        Text(
                          'Psychologist • 4:00 PM',
                          style: TextStyle(fontSize: 15.sp, color: AppColors.textGrey),
                        ),
                        SizedBox(height: 24.h),
                        Row(
                          children: [
                            SizedBox(
                              height: 50.h,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const GetReadyForSessionScreen()),
                                  );
                                },
                                icon: const Icon(Icons.videocam, color: Colors.white, size: 20),
                                label: const Text(
                                  'Join Session',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.successGreen,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.r)),
                                  elevation: 4,
                                  shadowColor: AppColors.successGreen.withValues(alpha: 0.3),
                                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                                ),
                              ),
                            ),
                            SizedBox(width: 16.w),
                            Container(
                              width: 50.w,
                              height: 50.h,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Icon(Icons.calendar_today_outlined, color: AppColors.textGrey, size: 22.w),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: buildBottomNav(context, 2, isTherapist: false),
    );
  }
}

class _SessionStep extends StatelessWidget {
  final int number;
  final String date;
  final String status; // completed, current, locked

  const _SessionStep({required this.number, required this.date, required this.status});

  @override
  Widget build(BuildContext context) {
    bool isCompleted = status == 'completed';
    bool isCurrent = status == 'current';
    bool isLocked = status == 'locked';

    return Column(
      children: [
        Container(
          width: 50.w,
          height: 50.w,
          decoration: BoxDecoration(
            color: isCompleted || isCurrent ? AppColors.successGreen : Colors.white,
            shape: BoxShape.circle,
            border: isCurrent ? Border.all(color: AppColors.successGreen, width: 3) : null,
          ),
          child: isCompleted
              ? const Icon(Icons.check, color: Colors.white, size: 24)
              : isLocked
                  ? Icon(Icons.lock, color: AppColors.textGrey, size: 20.w)
                  : Icon(Icons.event_note, color: AppColors.successGreen, size: 22.w),
        ),
        SizedBox(height: 8.h),
        Text(
          'Session $number',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.bold,
            color: isCurrent ? AppColors.successGreen : AppColors.textDark,
          ),
        ),
        Text(
          date,
          style: TextStyle(
            fontSize: 11.sp,
            color: isCurrent ? AppColors.successGreen : AppColors.textGrey,
            fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
