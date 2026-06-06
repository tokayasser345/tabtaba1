import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/i_need_support/data/services/patient_service.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_knowledge_library_screen.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:tabtaba/core/widgets/branded_shimmer.dart';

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

  // Loading & Error States
  bool _isLoading = true;
  String? _errorMessage;

  // Data
  Map<String, dynamic>? _dashboardData;
  Map<String, dynamic>? _moodStats;
  List<dynamic> _activities = [];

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
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final results = await Future.wait([
        _patientService.getDashboard(),
        _patientService.getMoodStats(),
        _patientService.getCalendarActivities(DateTime.now().year, DateTime.now().month),
      ]);

      if (!mounted) return;

      setState(() {
        if (results[0]['success'] == true) _dashboardData = results[0]['data'];
        if (results[1]['success'] == true) _moodStats = results[1]['data'];
        if (results[2]['success'] == true) _activities = results[2]['data']['days'] ?? [];
      });
    } catch (e) {
      if (mounted) setState(() => _errorMessage = e.toString());
    } finally {
      // PDF Page 4 requirements: ensure loading stops
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Gradient background enforcement
      decoration: const BoxDecoration(gradient: AppColors.verticalBackgroundGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _fetchData,
            color: AppColors.primary,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: _isLoading
                  ? _buildShimmerLoading()
                  : _errorMessage != null
                      ? _buildErrorState()
                      : _buildDashboardContent(),
            ),
          ),
        ),
        bottomNavigationBar: widget.hideBottomNav
            ? null
            : buildBottomNav(context, 0, isTherapist: false),
      ),
    );
  }

  Widget _buildDashboardContent() {
    final dash = _dashboardData;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildProfileImage(),
            const Spacer(),
            _buildLogo(),
            const Spacer(),
            _buildNotificationIcon(),
          ],
        ),
        SizedBox(height: 24.h),

        // Mood Selection (PDF Page 4: POST /api/Patient/add-mood)
        Text('Mood Vibe', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: AppColors.textDark)),
        SizedBox(height: 14.h),
        _buildMoodSelector(),
        SizedBox(height: 24.h),
        _buildMoodChart(),
        SizedBox(height: 24.h),

        // Stats Row (UserHomeResponse fields)
        if (dash != null) ...[
          _buildStatsRow(dash),
          SizedBox(height: 24.h),
          _buildWellnessSnapshot(dash),
        ],
        
        SizedBox(height: 24.h),
        Text('Calendar Activities', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700, color: AppColors.textDark)),
        SizedBox(height: 12.h),
        _buildActivitiesList(),
        SizedBox(height: 28.h),

        _buildLibraryButton(),
        SizedBox(height: 8.h),
      ],
    );
  }

  Widget _buildStatsRow(Map<String, dynamic> dash) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: 'DAILY STREAK',
            value: '${dash['StreakDays'] ?? 0}',
            unit: 'days',
            progress: ((dash['StreakDays'] ?? 0) / 30).clamp(0.0, 1.0),
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildStatCard(
            title: 'MEDITATION',
            value: '${dash['MeditationMins'] ?? 0}',
            unit: 'mins',
            subtitle: dash['MeditationIncreaseRate'] ?? 'Keep going!',
            subtitleIcon: Icons.trending_up,
            color: AppColors.white,
            isLight: true,
          ),
        ),
      ],
    );
  }

  Widget _buildWellnessSnapshot(Map<String, dynamic> dash) {
    return Container(
      width: double.infinity, padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8.r)]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(dash['CurrentStatus'] ?? 'Your wellness snapshot', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
          SizedBox(height: 12.h),
          Row(children: [
            _buildSnapshotChip('Mood avg', '${(dash['MoodAverage'] ?? 0.0).toStringAsFixed(1)}'),
            SizedBox(width: 8.w),
            _buildSnapshotChip('Entries', '${dash['TotalMoodEntries'] ?? 0}'),
          ]),
          if (dash['TopActivity'] != null) ...[
            SizedBox(height: 10.h),
            Text('Top activity: ${dash['TopActivity']}', style: TextStyle(color: AppColors.textGrey, fontSize: 12.sp)),
          ],
        ],
      ),
    );
  }

  Widget _buildSnapshotChip(String label, String value) {
    return Expanded(child: Container(padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w), decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(10.r)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: TextStyle(fontSize: 9.sp, color: AppColors.textGrey)), Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.primary))])));
  }

  Widget _buildMoodSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(moods.length, (i) {
        final selected = i == selectedMood;
        return GestureDetector(
          onTap: () async {
            setState(() => selectedMood = i);
            await _patientService.addMood(status: moods[i]);
            _fetchData(); // Refresh to update avg mood
          },
          child: Column(
            children: [
              Container(
                width: 56.w, height: 56.w,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : AppColors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5.r)],
                ),
                child: Icon(moodIcons[i], color: selected ? AppColors.white : AppColors.greyLight, size: 26.w),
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
    final chart = _moodStats?['WeeklyChart'] as List? ?? [];
    if (chart.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 160.h, padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r)),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: chart.asMap().entries.map((e) => FlSpot(e.key.toDouble(), (e.value['value'] ?? 0).toDouble())).toList(),
              isCurved: true, color: AppColors.primary, barWidth: 3, dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(show: true, color: AppColors.primary.withValues(alpha: 0.1)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({required String title, required String value, required String unit, String? subtitle, IconData? subtitleIcon, double? progress, required Color color, bool isLight = false}) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16.r), boxShadow: isLight ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8.r)] : null),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: isLight ? AppColors.textGrey : AppColors.white.withValues(alpha: 0.8), fontSize: 10.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 6.h),
          Text('$value $unit', style: TextStyle(color: isLight ? AppColors.textDark : AppColors.white, fontSize: 20.sp, fontWeight: FontWeight.w800)),
          if (progress != null) ...[SizedBox(height: 8.h), LinearProgressIndicator(value: progress, backgroundColor: Colors.white24, color: isLight ? AppColors.primary : Colors.white)],
        ],
      ),
    );
  }

  Widget _buildActivitiesList() {
    if (_activities.isEmpty) return const Center(child: Text('No recent activities'));
    return Column(
      children: _activities.take(3).map((a) => ListTile(
        title: Text(a['title'] ?? 'Activity'),
        subtitle: Text(a['date'] ?? ''),
        leading: Icon(Icons.circle, size: 12, color: AppColors.primary),
      )).toList(),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Error loading dashboard', style: TextStyle(color: AppColors.textGrey)),
          TextButton(onPressed: _fetchData, child: const Text('Retry')),
        ],
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildProfileImage() => CircleAvatar(radius: 25.r, backgroundColor: AppColors.primaryLight, child: Icon(Icons.person, color: AppColors.primary));
  Widget _buildLogo() => Image.asset(AppAssets.logo, width: 100.w);
  Widget _buildNotificationIcon() => Icon(Icons.notifications_outlined, color: AppColors.textDark);
  Widget _buildLibraryButton() => GreenButton(label: 'Explore Library', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KnowledgeLibraryScreen())));
}
