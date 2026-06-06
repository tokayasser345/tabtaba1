import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class BookingSuccessScreen extends StatelessWidget {
  final String doctorName;
  final DateTime sessionDate;
  final String sessionTime;
  final int durationMinutes;

  const BookingSuccessScreen({
    super.key,
    required this.doctorName,
    required this.sessionDate,
    required this.sessionTime,
    this.durationMinutes = 45,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // ✅ crucial for gradient visibility
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            // ✅ prevents "Bottom overflowed" by allowing scrolling
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return ConstrainedBox(
                  constraints: BoxConstraints(
                    // Ensures we can still push the CTA toward the bottom on tall screens
                    minHeight: constraints.maxHeight,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 16.h),

                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Success!',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 28.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.notifications_outlined,
                            color: AppColors.primary,
                            size: 24.w,
                          ),
                        ],
                      ),

                      SizedBox(height: 32.h),

                      // Success Icon
                      Center(
                        child: Container(
                          width: 140.w,
                          height: 140.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [AppColors.primary, Color(0xFF004D26)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Container(
                              width: 70.w,
                              height: 70.w,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.check,
                                color: AppColors.primary,
                                size: 40.w,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 24.h),

                      // Title & Subtitle
                      Text(
                        'Session Booked!',
                        style: TextStyle(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        'Your session is booked successfully.\nWe\'ve sent a confirmation to your email.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppColors.textGrey,
                          height: 1.5,
                        ),
                      ),

                      SizedBox(height: 24.h),

                      // Doctor & Session Details Card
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
                            // Doctor Info
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 28.r,
                                  backgroundColor: AppColors.primaryLight,
                                  child: Icon(
                                    Icons.person,
                                    color: AppColors.primary,
                                    size: 30.w,
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'PSYCHIATRIST',
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        doctorName,
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.textDark,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 20.h),
                            Divider(color: Colors.grey.shade200),
                            SizedBox(height: 20.h),

                            // Date & Time
                            _DetailRow(
                              icon: Icons.calendar_today_outlined,
                              label: 'DATE',
                              value: DateFormat(
                                'MMM dd, yyyy',
                              ).format(sessionDate),
                            ),
                            SizedBox(height: 16.h),
                            _DetailRow(
                              icon: Icons.access_time_outlined,
                              label: 'TIME',
                              value: '$sessionTime ($durationMinutes min)',
                            ),
                          ],
                        ),
                      ),

                      // ✅ Flexible spacing (no fixed bottom overflow):
                      // When there's room, this pushes CTAs down. When there's not,
                      // scroll view lets the user reach everything.
                      const Spacer(),

                      // Add to Calendar Button
                      SizedBox(
                        width: double.infinity,
                        height: 56.h,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Implement Add to Calendar logic
                          },
                          icon: Icon(
                            Icons.event_available_outlined,
                            color: Colors.white,
                            size: 22.w,
                          ),
                          label: Text(
                            'Add to Calendar',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            elevation: 0,
                          ),
                        ),
                      ),

                      SizedBox(height: 12.h),

                      // Go to Home Link
                      TextButton.icon(
                        onPressed: () {
                          // Navigate to Home and clear stack
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/home',
                            (route) => false,
                          );
                        },
                        icon: Icon(
                          Icons.home_outlined,
                          color: AppColors.primary,
                          size: 20.w,
                        ),
                        label: Text(
                          'Go to Home',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),

                      SizedBox(height: 8.h),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// Helper Widget for Details Row
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: AppColors.primary, size: 22.w),
        ),
        SizedBox(width: 16.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                color: AppColors.textGrey,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 15.sp,
                color: AppColors.textDark,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
