import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_booking_session_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_reviews_screen.dart';

class SessionCompleteScreen extends StatelessWidget {
  const SessionCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              SizedBox(height: 40.h),
              Text(
                'Session Complete',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Take a moment to breathe.',
                style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey),
              ),
              SizedBox(height: 24.h),

              // Main Card with Heart
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(40.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Green circle decoration top-right
                    Positioned(
                      top: -20.h,
                      right: -20.w,
                      child: Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFA5D6A7), Color(0xFFE8F5E9)],
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    // Pink circle decoration bottom-left
                    Positioned(
                      bottom: -20.h,
                      left: -20.w,
                      child: Container(
                        width: 80.w,
                        height: 80.w,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFF8BBD0), Color(0xFFFCE4EC)],
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        // Heart Icon
                        Icon(
                          Icons.favorite,
                          color: AppColors.successGreen,
                          size: 80.w,
                        ),
                        SizedBox(height: 24.h),
                        Text(
                          'Session Completed',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.successGreen,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          "You've taken a wonderful step for your mental wellbeing today. How are you feeling?",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textGrey,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Book Next Session Button
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BookingSessionScreen()),
                    );
                  },
                  icon: const Icon(Icons.event_available, color: Colors.white, size: 22),
                  label: const Text(
                    'Book Next Session',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.successGreen,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
                    elevation: 4,
                    shadowColor: AppColors.successGreen.withValues(alpha: 0.3),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Leave Feedback Button
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ReviewsScreen()),
                    );
                  },
                  icon: const Icon(Icons.rate_review_outlined, color: AppColors.successGreen, size: 22),
                  label: const Text(
                    'Leave Feedback',
                    style: TextStyle(color: AppColors.successGreen, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.r)),
                    elevation: 2,
                    side: BorderSide(color: AppColors.successGreen.withValues(alpha: 0.3)),
                  ),
                ),
              ),
              SizedBox(height: 32.h),

              // Daily Reflection
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                decoration: BoxDecoration(
                  color: Colors.purple[50],
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: Colors.purple[100],
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        'DAILY REFLECTION',
                        style: TextStyle(
                          color: Colors.purple[700],
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      '"Healing is not linear, but every session is a dot on the path to a brighter landscape."',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textDark,
                        fontStyle: FontStyle.italic,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
