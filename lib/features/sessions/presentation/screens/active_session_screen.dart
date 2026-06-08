import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class ActiveSessionScreen extends StatelessWidget {
  final String patientName;
  final String sessionTitle;

  const ActiveSessionScreen({
    super.key,
    this.patientName = '',
    this.sessionTitle = '',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F6),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          sessionTitle.isNotEmpty ? sessionTitle : 'Active Session',
          style: const TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.videocam, size: 80.w, color: AppColors.primary),
            SizedBox(height: 20.h),
            Text(
              patientName.isNotEmpty ? 'Session with $patientName' : 'Session in Progress',
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            SizedBox(height: 12.h),
            Text(
              'Your session is active.',
              style: TextStyle(fontSize: 15.sp, color: AppColors.textGrey),
            ),
          ],
        ),
      ),
    );
  }
}
