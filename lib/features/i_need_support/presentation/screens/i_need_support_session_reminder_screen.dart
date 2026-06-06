import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_doctor_profile_screen.dart';
import 'package:tabtaba/features/i_need_support/data/models/therapist_profile_model.dart';

class SessionReminderScreen extends StatelessWidget {
  const SessionReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Session Reminder',
          style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 100.h, 20.w, 20.w),
          child: Column(
            children: [
              // Doctor Avatar
              Stack(
                children: [
                  CircleAvatar(
                    radius: 50.r,
                    backgroundColor: AppColors.primaryLight,
                    child: const Icon(Icons.person, color: AppColors.successGreen, size: 50),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: Colors.pink[100],
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: const Text(
                        'AVAILABLE',
                        style: TextStyle(color: Colors.pink, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Main Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'STARTS IN 10 MINUTES',
                      style: TextStyle(
                        color: AppColors.successGreen,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        children: [
                          const TextSpan(text: 'Your session with '),
                          TextSpan(
                            text: 'Dr. yasser',
                            style: TextStyle(color: AppColors.successGreen),
                          ),
                          const TextSpan(text: ' starts in 10 minutes'),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    SizedBox(
                      width: double.infinity,
                      height: 54.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => DoctorProfileScreen(
                              doctor: Therapist(
                                id: 1,
                                therapistGuid: 'guid-1',
                                fullName: 'Dr. yasser',
                                specialization: 'Consultant',
                                rating: 4.9,
                                imageUrl: 'assets/profile/dr.png',
                              ),
                            )),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.successGreen,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27.r)),
                          elevation: 4,
                          shadowColor: AppColors.successGreen.withValues(alpha: 0.3),
                        ),
                        child: const Text(
                          '👉 Join Now',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.event_repeat, color: AppColors.textGrey),
                      label: const Text(
                        'Reschedule',
                        style: TextStyle(color: AppColors.textGrey),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Date & Time Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.calendar_today, color: AppColors.successGreen, size: 24.w),
                          SizedBox(height: 8.h),
                          Text(
                            'TODAY',
                            style: TextStyle(color: AppColors.textGrey, fontSize: 11.sp, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            DateFormat('MMM dd, yyyy').format(DateTime.now()),
                            style: TextStyle(color: AppColors.textDark, fontSize: 14.sp, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.access_time, color: AppColors.successGreen, size: 24.w),
                          SizedBox(height: 8.h),
                          Text(
                            'TIME',
                            style: TextStyle(color: AppColors.textGrey, fontSize: 11.sp, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            '14:00 - 14:45',
                            style: TextStyle(color: AppColors.textDark, fontSize: 14.sp, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Quick Prep
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFCE4EC), Color(0xFFF3E5F5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.tune, color: AppColors.textDark, size: 20.w),
                        SizedBox(width: 8.w),
                        Text(
                          'Quick Prep',
                          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    _PrepItem(label: 'Find a quiet, private space'),
                    SizedBox(height: 12.h),
                    _PrepItem(label: 'Check your internet connection'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrepItem extends StatelessWidget {
  final String label;
  const _PrepItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: const BoxDecoration(color: AppColors.successGreen, shape: BoxShape.circle),
          child: const Icon(Icons.check, color: Colors.white, size: 14),
        ),
        SizedBox(width: 12.w),
        Text(label, style: TextStyle(fontSize: 14.sp, color: AppColors.textDark)),
      ],
    );
  }
}
