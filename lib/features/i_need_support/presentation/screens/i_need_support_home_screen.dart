import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';
import 'package:tabtaba/features/patient/data/services/patient_service.dart';
import 'package:tabtaba/features/patient/data/models/user_home_response.dart';
import 'package:tabtaba/features/patient/data/models/mood_analytics_response.dart';
import 'package:tabtaba/features/patient/data/models/calendar_month_result_dto.dart';
import 'package:tabtaba/features/patient/presentation/screens/edit_profile_screen.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_knowledge_library_screen.dart';
import 'package:tabtaba/features/shared/presentation/screens/notifications_screen.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shimmer/shimmer.dart';

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({
    super.key,
    this.hideBottomNav = false,
    this.onOpenRelaxTab,
  });

  final bool hideBottomNav;
  final VoidCallback? onOpenRelaxTab;

  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
  final PatientService _patientService = PatientService();
  int selectedMood = 2;
  DateTime? _lastBackPressed;
  
  bool _isLoading = true;
  UserHomeResponse? _dashboardData;
  MoodAnalyticsResponse? _moodStats;
  List<CalendarDayActivity> _activities = [];

  final List<String> moods = const ['DEPRESSED', 'SAD', 'NEUTRAL', 'HAPPY'];
  final List<IconData> moodIcons = const [
    Icons.sentiment_very_dissatisfied,
    Icons.sentiment_dissatisfied,
    Icons.sentiment_neutral,
    Icons.sentiment_satisfied,
  ];

  @override
  void initState() {
    super.initState();
    _fetchDashboard();
  }

  Future<void> _fetchDashboard() async {
    setState(() => _isLoading = true);
    
    final now = DateTime.now();
    final results = await Future.wait([
      _patientService.getDashboard(),
      _patientService.getMoodStats(),
      _patientService.getCalendarActivities(now.year, now.month),
    ]);
    
    if (mounted) {
      setState(() {
        if (results[0]['success'] == true) {
          _dashboardData = results[0]['data'] as UserHomeResponse?;
        }
        if (results[1]['success'] == true) {
          _moodStats = results[1]['data'] as MoodAnalyticsResponse?;
        }
        if (results[2]['success'] == true) {
          final calendar = results[2]['data'] as CalendarMonthResultDto?;
          _activities = calendar?.days ?? [];
        }
        _isLoading = false;
      });
    }
  }

  Future<void> _onProfileTap() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditProfileScreen()),
    );
    if (result == true) {
      _fetchDashboard();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;
        final now = DateTime.now();
        if (_lastBackPressed == null || now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
          _lastBackPressed = now;
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Press back again to exit the app')));
          return;
        }
        SystemNavigator.pop();
      },
      child: ResponsiveScreenWrapper(
        showAIButton: true,
        body: RefreshIndicator(
          onRefresh: _fetchDashboard,
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: _isLoading 
              ? _buildShimmerLoading()
              : Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: _onProfileTap,
                                child: _buildProfileImage(),
                              ),
                              const Spacer(),
                              _buildLogo(),
                              const Spacer(),
                              _buildNotificationIcon(),
                            ],
                          ),
                          SizedBox(height: 22.h),
                          Text('Mood Vibe', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                          SizedBox(height: 14.h),
                          _buildMoodSelector(),
                          SizedBox(height: 22.h),
                          _buildMoodChart(),
                          SizedBox(height: 22.h),
                          _buildStatsRow(),
                          SizedBox(height: 22.h),
                          Text('Upcoming Sessions', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                          SizedBox(height: 12.h),
                          _buildUpcomingSessions(),
                          SizedBox(height: 22.h),
                          Text('Calendar Activities', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                          SizedBox(height: 12.h),
                          _buildActivitiesList(),
                          SizedBox(height: 28.h),
                          _buildLibraryButton(),
                          SizedBox(height: 8.h),
                        ],
                      ),
                    ),
                  ],
                ),
          ),
        ),
        bottomNavigationBar: widget.hideBottomNav ? null : buildBottomNav(context, 0, isTherapist: false),
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(radius: 25.r, backgroundColor: Colors.white),
                Container(width: 100.w, height: 40.h, color: Colors.white),
                Icon(Icons.notifications, size: 24.w, color: Colors.white),
              ],
            ),
            SizedBox(height: 40.h),
            Container(width: double.infinity, height: 100.h, color: Colors.white),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(child: Container(height: 120.h, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r)))),
                SizedBox(width: 12.w),
                Expanded(child: Container(height: 120.h, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r)))),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    return CircleAvatar(
      radius: 25.r,
      backgroundColor: AppColors.primaryLight,
      child: Icon(Icons.person, color: AppColors.primary, size: 24.w),
    );
  }

  Widget _buildLogo() {
    return Image.asset(
      AppAssets.logo,
      width: 142.w,
      height: 142.h,
      filterQuality: FilterQuality.high,
      isAntiAlias: true,
      errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
    );
  }

  Widget _buildNotificationIcon() {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const NotificationsScreen())),
      child: Icon(Icons.notifications_outlined, color: AppColors.textDark, size: 24.w),
    );
  }

  Widget _buildMoodSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(moods.length, (i) {
        final selected = i == selectedMood;
        return GestureDetector(
          onTap: () async {
            setState(() => selectedMood = i);
            final result = await _patientService.addMood(
              status: moods[i],
              note: 'Tracked from dashboard',
            );
            if (!mounted) return;
            if (result['success']) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Mood tracked: ${moods[i]}')));
              _fetchDashboard(); // Refresh stats and chart
            } else {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to track mood')));
            }
          },
          child: Column(
            children: [
              Container(
                width: 60.w,
                height: 60.w,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : AppColors.white,
                  shape: BoxShape.circle,
                  boxShadow: selected
                      ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 10.r, spreadRadius: 2.r)]
                      : [BoxShadow(color: AppColors.textDark.withValues(alpha: 0.06), blurRadius: 6.r, offset: Offset(0, 2.h))],
                ),
                child: Icon(moodIcons[i], color: selected ? AppColors.white : AppColors.greyLight, size: 28.w),
              ),
              SizedBox(height: 6.h),
              Text(moods[i], style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.w600, color: selected ? AppColors.primary : AppColors.textGrey)),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildMoodChart() {
    final chart = _moodStats?.weeklyChart ?? [];
    if (chart.isEmpty) return const SizedBox.shrink();

    final spots = chart.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.value);
    }).toList();

    return Container(
      height: 180.h,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10.r, offset: Offset(0, 4.h))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mood Trend', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.textGrey)),
          SizedBox(height: 12.h),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: AppColors.primary,
                    barWidth: 4,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: true, color: AppColors.primary.withValues(alpha: 0.2)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: 'DAILY STREAK',
            value: _dashboardData?.streakDays.toString() ?? '0',
            unit: 'days',
            progress: (_dashboardData?.streakDays ?? 0) > 0 ? 0.7 : 0.1,
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildStatCard(
            title: 'MEDITATION',
            value: _dashboardData?.meditationMins.toString() ?? '0',
            unit: 'mins',
            subtitle: _dashboardData?.meditationIncreaseRate.isNotEmpty == true
                ? _dashboardData!.meditationIncreaseRate
                : (_dashboardData?.currentStatus.isNotEmpty == true
                    ? _dashboardData!.currentStatus
                    : 'Keep going!'),
            subtitleIcon: Icons.self_improvement,
            color: AppColors.white,
            isLight: true,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String unit,
    String? subtitle,
    IconData? subtitleIcon,
    double? progress,
    required Color color,
    Color? valueColor,
    bool isLight = false,
  }) {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: isLight
            ? [BoxShadow(color: AppColors.textDark.withValues(alpha: 0.04), blurRadius: 10.r, offset: Offset(0, 4.h))]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: isLight ? AppColors.textGrey : AppColors.white.withValues(alpha: 0.7), fontSize: 11.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 6.h),
          RichText(
            text: TextSpan(
              text: '$value ',
              style: TextStyle(color: valueColor ?? (isLight ? AppColors.textDark : AppColors.white), fontSize: 26.sp, fontWeight: FontWeight.w800),
              children: [TextSpan(text: unit, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: isLight ? AppColors.textDark : AppColors.white))],
            ),
          ),
          if (progress != null) ...[
            SizedBox(height: 10.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.r),
              child: LinearProgressIndicator(value: progress, backgroundColor: AppColors.white.withValues(alpha: 0.3), valueColor: const AlwaysStoppedAnimation<Color>(AppColors.white), minHeight: 5.h),
            ),
          ],
          if (subtitle != null) ...[
            SizedBox(height: 4.h),
            Row(
              children: [
                if (subtitleIcon != null) ...[Icon(subtitleIcon, color: isLight ? AppColors.primary : AppColors.white.withValues(alpha: 0.7), size: 14.w), SizedBox(width: 4.w)],
                Expanded(child: Text(subtitle, style: TextStyle(color: isLight ? AppColors.primary : AppColors.white.withValues(alpha: 0.7), fontSize: 11.sp, fontWeight: FontWeight.w600))),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildUpcomingSessions() {
    final dash = _dashboardData;
    if (dash == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dash.currentStatus.isNotEmpty ? dash.currentStatus : 'Your wellness snapshot',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              _buildSnapshotChip('Mood avg', dash.moodAverage.toStringAsFixed(1)),
              SizedBox(width: 8.w),
              _buildSnapshotChip('Entries', '${dash.totalMoodEntries}'),
            ],
          ),
          if (dash.topActivity.isNotEmpty) ...[
            SizedBox(height: 10.h),
            Text(
              'Top activity: ${dash.topActivity}',
              style: TextStyle(color: AppColors.textGrey, fontSize: 12.sp),
            ),
          ],
          if (dash.activitiesDone > 0) ...[
            SizedBox(height: 4.h),
            Text(
              '${dash.activitiesDone} activities completed',
              style: TextStyle(color: AppColors.primary, fontSize: 12.sp),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSnapshotChip(String label, String value) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 10.sp, color: AppColors.textGrey)),
            Text(value, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.primary)),
          ],
        ),
      ),
    );
  }

  Widget _buildActivitiesList() {
    if (_activities.isEmpty) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r)),
        child: Column(
          children: [
            Icon(Icons.calendar_today, size: 40.w, color: Colors.grey.shade300),
            SizedBox(height: 8.h),
            Text('No activities this month', style: TextStyle(color: Colors.grey.shade500, fontSize: 14.sp)),
          ],
        ),
      );
    }

    return Column(
      children: _activities.map((activity) {
        return Container(
          margin: EdgeInsets.only(bottom: 8.h),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r), border: Border(left: BorderSide(color: AppColors.primary, width: 4.w))),
          child: ListTile(
            title: Text(activity.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
            subtitle: Text(activity.date, style: TextStyle(color: AppColors.textGrey, fontSize: 12.sp)),
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(8.r)),
              child: Text(activity.type, style: TextStyle(color: AppColors.primary, fontSize: 10.sp, fontWeight: FontWeight.bold)),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLibraryButton() {
    return Row(
      children: [
        SizedBox(
          width: 160.w,
          child: GreenButton(
            label: 'Go to the library',
            onTap: () {
              if (widget.onOpenRelaxTab != null) {
                widget.onOpenRelaxTab!();
              } else {
                Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const KnowledgeLibraryScreen()));
              }
            },
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
