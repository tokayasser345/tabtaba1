import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_session_complete_screen.dart';

class GetReadyForSessionScreen extends StatefulWidget {
  const GetReadyForSessionScreen({super.key});

  @override
  State<GetReadyForSessionScreen> createState() => _GetReadyForSessionScreenState();
}

class _GetReadyForSessionScreenState extends State<GetReadyForSessionScreen> {
  bool _microphoneOn = true;
  bool _cameraOn = true;
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Text(
                'Get ready for\nyour session',
                style: TextStyle(
                  fontSize: 36.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  height: 1.1,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                "Take a deep breath. We're setting up a calm space for your conversation with Dr. Elena Aris.",
                style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5),
              ),
              SizedBox(height: 24.h),

              // Therapist Info Card
              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 35.r,
                          backgroundColor: const Color(0xFF2D6A6A),
                          child: const Icon(Icons.person, color: Colors.white, size: 35),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: AppColors.successGreen.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Text(
                                  'THERAPIST',
                                  style: TextStyle(
                                    color: AppColors.successGreen,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                'Dr. Elena Aris',
                                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                              ),
                              Text(
                                'Specialist in Mindfulness-Based Stress Reduction',
                                style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey, height: 1.3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: _InfoBox(
                            icon: Icons.calendar_today,
                            label: 'DATE',
                            value: 'Today, Oct 24',
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: _InfoBox(
                            icon: Icons.access_time,
                            label: 'TIME',
                            value: '2:30 PM\n(45m)',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(14.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F0F0),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.videocam_outlined, color: AppColors.successGreen, size: 18.w),
                              SizedBox(width: 6.w),
                              Text(
                                'TYPE',
                                style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold, color: AppColors.textGrey, letterSpacing: 1),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'Virtual Sanctuary Session',
                            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.textDark),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Intentions & Notes
              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.format_list_bulleted, color: AppColors.successGreen, size: 22.w),
                        SizedBox(width: 8.w),
                        Text(
                          'Intentions & Notes',
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Writing down your thoughts can help ground you before the session begins.',
                      style: TextStyle(fontSize: 13.sp, color: AppColors.textGrey, height: 1.4),
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      padding: EdgeInsets.all(14.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F8F8),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: TextField(
                        controller: _notesController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'What would you like to talk about today?',
                          hintStyle: TextStyle(color: AppColors.textGrey.withValues(alpha: 0.5), fontSize: 14.sp),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Hardware Check
              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8E8E8),
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.mic, color: AppColors.successGreen, size: 22.w),
                        SizedBox(width: 8.w),
                        Text(
                          'Hardware Check',
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Microphone
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: Icon(Icons.mic, color: AppColors.successGreen, size: 22.w),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Microphone',
                                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600, color: AppColors.textDark),
                              ),
                              Text(
                                'Default device active',
                                style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _microphoneOn,
                          onChanged: (val) => setState(() => _microphoneOn = val),
                          activeThumbColor: Colors.white,
                          activeTrackColor: AppColors.successGreen,
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: AppColors.textGrey,
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Camera
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: Icon(Icons.videocam, color: AppColors.successGreen, size: 22.w),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Camera',
                                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600, color: AppColors.textDark),
                              ),
                              Text(
                                'High definition on',
                                style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _cameraOn,
                          onChanged: (val) => setState(() => _cameraOn = val),
                          activeThumbColor: Colors.white,
                          activeTrackColor: AppColors.successGreen,
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: AppColors.textGrey,
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Camera Preview
                    Container(
                      height: 120.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Stack(
                        children: [
                          // Placeholder for camera preview
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.grey[300]!, Colors.grey[400]!],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                          Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8.w),
                                  decoration: BoxDecoration(
                                    color: AppColors.successGreen.withValues(alpha: 0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.check_circle_outline, color: AppColors.successGreen, size: 28.w),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  'CAMERA PREVIEW READY',
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textDark,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Start Session Button
              SizedBox(
                width: double.infinity,
                height: 58.h,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SessionCompleteScreen()),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward, color: Colors.white),
                  label: const Text(
                    'Start Session',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.successGreen,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
                    elevation: 4,
                    shadowColor: AppColors.successGreen.withValues(alpha: 0.3),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Center(
                child: Text(
                  '"The best way to capture moments is to pay attention."',
                  style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey, fontStyle: FontStyle.italic),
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

class _InfoBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoBox({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.successGreen, size: 16.w),
              SizedBox(width: 4.w),
              Text(
                label,
                style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold, color: AppColors.textGrey, letterSpacing: 1),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            value,
            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600, color: AppColors.textDark, height: 1.3),
          ),
        ],
      ),
    );
  }
}
