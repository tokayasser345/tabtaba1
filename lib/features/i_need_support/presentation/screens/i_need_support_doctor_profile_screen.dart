import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_booking_screen.dart';
import 'package:tabtaba/features/i_need_support/data/models/therapist_profile_model.dart';
import 'package:tabtaba/features/i_need_support/data/services/session_service.dart';

class DoctorProfileScreen extends StatefulWidget {
  final Therapist doctor;
  const DoctorProfileScreen({super.key, required this.doctor});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  final SessionService _sessionService = SessionService();
  TherapistProfileModel? _profile;
  bool _isFetchingDetails = true;
  String? _errorMessage;

  int selectedDay = 0;
  String? selectedTime;

  @override
  void initState() {
    super.initState();
    _fetchProfileDetails();
  }

  Future<void> _fetchProfileDetails() async {
    if (!mounted) return;
    setState(() {
      _isFetchingDetails = true;
      _errorMessage = null;
    });

    try {
      final profileId = widget.doctor.therapistGuid.isNotEmpty
          ? widget.doctor.therapistGuid
          : widget.doctor.id.toString();
      final profile = await _sessionService.getTherapistProfile(profileId);
      if (mounted) {
        setState(() {
          _profile = profile;
          _isFetchingDetails = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isFetchingDetails = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show partial data from widget.doctor while fetching full profile details
    final String fullName = _profile?.fullName ?? widget.doctor.fullName;
    final String specialization = _profile?.specialization ?? widget.doctor.specialization;
    final String imageUrl = _profile?.imageUrl ?? widget.doctor.imageUrl;
    final double rating = _profile?.rating ?? widget.doctor.rating;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with Doctor Info
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(20.w, 100.h, 20.w, 20.w),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE8F5E9), Colors.transparent],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50.r,
                      backgroundColor: AppColors.primaryLight,
                      backgroundImage: imageUrl.startsWith('http') 
                          ? NetworkImage(imageUrl) as ImageProvider
                          : AssetImage(imageUrl),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            fullName,
                            style: TextStyle(
                              fontSize: 22.sp, 
                              fontWeight: FontWeight.bold, 
                              color: AppColors.textDark,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        const Icon(Icons.verified, color: AppColors.successGreen, size: 22),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      specialization,
                      style: TextStyle(color: AppColors.textGrey, fontSize: 14.sp),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        SizedBox(width: 4.w),
                        Text(
                          rating.toString(),
                          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark, fontSize: 14.sp),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '• (${_profile?.reviewsCount ?? "..."} Reviews)',
                          style: TextStyle(color: AppColors.textGrey, fontSize: 13.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: AppColors.successGreen.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.psychology, color: AppColors.successGreen, size: 16),
                          SizedBox(width: 6.w),
                          Flexible(
                            child: Text(
                              _profile != null 
                                ? 'Best for: ${_profile!.specialties.take(2).join(" & ")}'
                                : 'Loading specialties...',
                              style: TextStyle(color: AppColors.successGreen, fontSize: 12.sp, fontWeight: FontWeight.w600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.headphones, size: 18),
                      label: const Text('Listen to Intro'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.successGreen,
                        side: const BorderSide(color: AppColors.successGreen),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Patient Match
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.successGreen.withValues(alpha: 0.3)),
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
                            padding: EdgeInsets.all(12.w),
                            decoration: const BoxDecoration(
                              color: AppColors.successGreen,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.favorite_border, color: Colors.white, size: 24),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'PATIENT MATCH',
                                  style: TextStyle(color: AppColors.textGrey, fontSize: 11.sp, fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  _profile != null ? 'You match ${_profile!.matchPercentage}%' : 'Calculating match...',
                                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            _profile != null ? '${_profile!.matchPercentage}%' : '...',
                            style: TextStyle(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.successGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              if (_isFetchingDetails && _profile == null) 
                const _ProfileShimmer()
              else if (_errorMessage != null && _profile == null)
                _buildErrorState()
              else 
                _buildProfileContent(_profile!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Icon(Icons.error_outline_rounded, color: AppColors.red, size: 48.w),
            SizedBox(height: 12.h),
            Text('Failed to load profile details', style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w600)),
            TextButton(onPressed: _fetchProfileDetails, child: const Text('Retry'))
          ],
        ),
      ),
    );
  }

  Widget _buildProfileContent(TherapistProfileModel profile) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // About the Doctor
          Text(
            'About the Doctor',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '"Helping you understand yourself and find peace within 💙"',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.successGreen,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  profile.bio,
                  style: TextStyle(fontSize: 13.sp, color: AppColors.textDark, height: 1.5),
                ),
                SizedBox(height: 16.h),
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EXPERIENCE',
                            style: TextStyle(color: AppColors.textGrey, fontSize: 11.sp, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            profile.yearsOfExperience,
                            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EDUCATION',
                            style: TextStyle(color: AppColors.textGrey, fontSize: 11.sp, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            profile.educationSummary,
                            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Specialties
          Text(
            'Specialties',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: profile.specialties.map((s) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  s,
                  style: TextStyle(fontSize: 13.sp, color: AppColors.textDark, fontWeight: FontWeight.w500),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 24.h),

          // Education & Certifications
          Text(
            'Education & Certifications',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              children: profile.educationCertifications.map((edu) {
                return Padding(
                  padding: EdgeInsets.only(bottom: edu == profile.educationCertifications.last ? 0 : 16.h),
                  child: _EduItem(
                    icon: edu.iconType == 'school' ? Icons.school : Icons.verified_user,
                    title: edu.title,
                    subtitle: edu.subtitle,
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 24.h),

          // Available Slots
          if (profile.availability.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Available Slots',
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => INeedSupportBookingScreen(
                          doctorId: profile.id,
                          therapistGuid: profile.therapistGuid,
                          doctorName: profile.fullName,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'View Calendar',
                    style: TextStyle(color: AppColors.successGreen, fontSize: 13.sp, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            SizedBox(
              height: 75.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: profile.availability.length,
                itemBuilder: (context, index) {
                  final day = profile.availability[index];
                  final isSelected = index == selectedDay;
                  return Padding(
                    padding: EdgeInsets.only(right: 12.w),
                    child: GestureDetector(
                      onTap: () => setState(() {
                        selectedDay = index;
                        selectedTime = null; 
                      }),
                      child: Container(
                        width: 65.w,
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF064E3B) : Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              day.day,
                              style: TextStyle(
                                color: isSelected ? Colors.white70 : AppColors.textGrey,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              day.date,
                              style: TextStyle(
                                color: isSelected ? Colors.white : AppColors.textDark,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: profile.availability[selectedDay].slots.map((slot) {
                final isSelected = selectedTime == slot.time;
                return GestureDetector(
                  onTap: () {
                    if (slot.available) {
                      setState(() => selectedTime = slot.time);
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: !slot.available
                          ? AppColors.border.withValues(alpha: 0.5)
                          : isSelected
                              ? AppColors.successGreen
                              : Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isSelected ? AppColors.successGreen : AppColors.border,
                      ),
                    ),
                    child: Text(
                      slot.time,
                      style: TextStyle(
                        color: !slot.available
                            ? AppColors.textGrey.withValues(alpha: 0.5)
                            : isSelected
                                ? Colors.white
                                : AppColors.textDark,
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 24.h),
          ],

          // Patient Reviews
          if (profile.patientReviews.isNotEmpty) ...[
            Text(
              'Patient Reviews',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            SizedBox(height: 12.h),
            ...profile.patientReviews.map((review) {
              return Container(
                margin: EdgeInsets.only(bottom: 12.h),
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: List.generate(5, (i) {
                        return Icon(
                          Icons.star, 
                          color: i < review.rating ? Colors.amber : Colors.grey[300], 
                          size: 18.w
                        );
                      }),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '"${review.comment}"',
                      style: TextStyle(fontSize: 13.sp, color: AppColors.textDark, height: 1.5, fontStyle: FontStyle.italic),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '- ${review.patientName}',
                      style: TextStyle(fontSize: 11.sp, color: AppColors.textGrey, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              );
            }),
            SizedBox(height: 24.h),
          ],

          // Book Now Button
          SizedBox(
            width: double.infinity,
            height: 54.h,
            child: ElevatedButton(
              onPressed: () {
                if (selectedTime == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select a date and time first')),
                  );
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => INeedSupportBookingScreen(
                      doctorId: profile.id,
                      therapistGuid: profile.therapistGuid,
                      doctorName: profile.fullName,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.successGreen,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27.r)),
                elevation: 0,
              ),
              child: const Text(
                'Book Appointment',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}

class _EduItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _EduItem({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.successGreen.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: AppColors.successGreen, size: 24.w),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileShimmer extends StatefulWidget {
  const _ProfileShimmer();

  @override
  State<_ProfileShimmer> createState() => _ProfileShimmerState();
}

class _ProfileShimmerState extends State<_ProfileShimmer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Header Shimmer - Empty but space reserved
          SizedBox(height: 350.h),
          
          // Content Shimmer
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmerBox(150.w, 22.h), // About header
                SizedBox(height: 12.h),
                _shimmerBox(double.infinity, 120.h, radius: 16.r), // About card
                SizedBox(height: 24.h),
                _shimmerBox(100.w, 22.h), // Specialties header
                SizedBox(height: 12.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: List.generate(4, (index) => _shimmerBox(70.w, 32.h, radius: 20.r)),
                ),
                SizedBox(height: 24.h),
                _shimmerBox(double.infinity, 150.h, radius: 16.r), // Education card
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _shimmerBox(double width, double height, {double radius = 4}) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.greyBg3,
                AppColors.greyBg4.withValues(alpha: 0.5),
                AppColors.greyBg3,
              ],
              stops: [0.0, _controller.value, 1.0],
            ),
          ),
        );
      },
    );
  }
}
