import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/i_need_support/data/services/session_service.dart';
import 'package:tabtaba/features/i_need_support/data/models/therapist_profile_model.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_doctor_profile_screen.dart';

class TherapistsListScreen extends StatefulWidget {
  const TherapistsListScreen({super.key});

  @override
  State<TherapistsListScreen> createState() => _TherapistsListScreenState();
}

class _TherapistsListScreenState extends State<TherapistsListScreen> {
  final SessionService _sessionService = SessionService();
  int selectedFilter = 0;
  final List<String> filters = ['All Specialists', 'Anxiety', 'Depression', 'ADHD', 'OCD'];
  
  bool _isLoading = true;
  List<Therapist> _therapists = [];

  @override
  void initState() {
    super.initState();
    _fetchTherapists();
  }

  Future<void> _fetchTherapists() async {
    setState(() => _isLoading = true);
    final results = await _sessionService.getDoctors(
      specialization: selectedFilter == 0 ? null : filters[selectedFilter],
    );
    if (mounted) {
      setState(() {
        _therapists = results;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      bottomNavigationBar: buildBottomNav(context, 2, isTherapist: false),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: AppColors.textGrey),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: TextField(
                          onSubmitted: (val) => _fetchTherapists(),
                          decoration: InputDecoration(
                            hintText: 'Search by name or condition...',
                            hintStyle: TextStyle(color: AppColors.textGrey, fontSize: 14.sp),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 40.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: filters.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedFilter;
                    return Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: GestureDetector(
                        onTap: () {
                          setState(() => selectedFilter = index);
                          _fetchTherapists();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.successGreen : Colors.white,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: isSelected ? AppColors.successGreen : AppColors.border,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              filters[index],
                              style: TextStyle(
                                color: isSelected ? Colors.white : AppColors.textDark,
                                fontWeight: FontWeight.w500,
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 12.h),
              Expanded(
                child: _isLoading 
                  ? const Center(child: CircularProgressIndicator())
                  : _therapists.isEmpty 
                    ? const Center(child: Text('No doctors found'))
                    : ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: _therapists.length,
                itemBuilder: (context, index) {
                  final t = _therapists[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 35.r,
                              backgroundColor: AppColors.primaryLight,
                              backgroundImage: t.imageUrl.startsWith('http') 
                                ? NetworkImage(t.imageUrl) as ImageProvider
                                : AssetImage(t.imageUrl),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        t.fullName,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                                        decoration: BoxDecoration(
                                          color: AppColors.successGreen.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(10.r),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.star, color: AppColors.successGreen, size: 14.w),
                                            SizedBox(width: 2.w),
                                            Text(
                                              '${t.rating}',
                                              style: TextStyle(
                                                color: AppColors.successGreen,
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    t.specialization,
                                    style: TextStyle(color: AppColors.textGrey, fontSize: 13.sp),
                                  ),
                                  SizedBox(height: 8.h),
                                  Wrap(
                                    spacing: 6.w,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryLight,
                                          borderRadius: BorderRadius.circular(8.r),
                                        ),
                                        child: Text(
                                          t.specialization.toUpperCase(),
                                          style: TextStyle(
                                            color: AppColors.textDark,
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        SizedBox(
                          width: double.infinity,
                          height: 48.h,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DoctorProfileScreen(doctor: t),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.successGreen,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
                              elevation: 0,
                            ),
                            child: const Text(
                              'VIEW PROFILE',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      )
    );
  }
}
