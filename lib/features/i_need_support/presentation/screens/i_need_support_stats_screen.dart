import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/patient/data/models/mood_analytics_response.dart';
import 'package:tabtaba/features/patient/data/services/patient_service.dart';
import 'package:tabtaba/features/shared/presentation/widgets/app_bottom_nav_bar.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  final PatientService _patientService = PatientService();
  bool _isLoading = true;
  MoodAnalyticsResponse? _stats;

  @override
  void initState() {
    super.initState();
    _fetchStats();
  }

  Future<void> _fetchStats() async {
    setState(() => _isLoading = true);
    final result = await _patientService.getMoodStats();
    if (mounted) {
      setState(() {
        if (result['success'] == true) {
          _stats = result['data'] as MoodAnalyticsResponse?;
        }
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: SafeArea(
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.verticalBackgroundGradient,
              ),
              child: _isLoading
                  ? _buildShimmer()
                  : RefreshIndicator(
                      onRefresh: _fetchStats,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(20.w),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/logo/logo.png',
                                height: 120.h,
                                width: 120.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: Column(
                                children: [
                                  _buildLineChartCard(),
                                  SizedBox(height: 20.h),
                                  _buildBarChartCard(),
                                  SizedBox(height: 24.h),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: 5,
            hide: widget.hideBottomNav,
            isTherapist: false,
          ),
        ),
        Positioned(right: 16, bottom: 100, child: buildAIChatButton(context)),
      ],
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            CircleAvatar(radius: 60.r, backgroundColor: Colors.white),
            SizedBox(height: 24.h),
            Container(height: 220.h, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24.r))),
            SizedBox(height: 20.h),
            Container(height: 220.h, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24.r))),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChartCard() {
    final chart = _stats?.weeklyChart ?? [];
    final positive = _stats?.positiveVibePercentage ?? '0';

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mood Tracking', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          Text('$positive% Positive Vibes', style: TextStyle(fontSize: 14.sp, color: Colors.grey)),
          SizedBox(height: 24.h),
          SizedBox(
            height: 180.h,
            child: chart.isEmpty
                ? Center(child: Text('No mood data yet', style: TextStyle(color: Colors.grey, fontSize: 14.sp)))
                : LineChart(
                    LineChartData(
                      gridData: const FlGridData(show: false),
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final i = value.toInt();
                              if (i < 0 || i >= chart.length) return const SizedBox.shrink();
                              return Text(
                                chart[i].label.length > 3
                                    ? chart[i].label.substring(0, 3).toUpperCase()
                                    : chart[i].label.toUpperCase(),
                                style: TextStyle(fontSize: 10.sp, color: Colors.grey),
                              );
                            },
                          ),
                        ),
                        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: chart.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.value)).toList(),
                          isCurved: true,
                          color: AppColors.primary,
                          barWidth: 3,
                          dotData: const FlDotData(show: true),
                          belowBarData: BarAreaData(
                            show: true,
                            color: AppColors.primary.withValues(alpha: 0.15),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChartCard() {
    final chart = _stats?.weeklyChart ?? [];

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Chart', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 24.h),
          SizedBox(
            height: 180.h,
            child: chart.isEmpty
                ? Center(child: Text('No weekly data', style: TextStyle(color: Colors.grey, fontSize: 14.sp)))
                : BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: chart.map((e) => e.value).fold<double>(0, (a, b) => a > b ? a : b) + 1,
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final i = value.toInt();
                              if (i < 0 || i >= chart.length) return const SizedBox.shrink();
                              return Text(
                                chart[i].label.length > 3
                                    ? chart[i].label.substring(0, 3)
                                    : chart[i].label,
                                style: TextStyle(fontSize: 10.sp),
                              );
                            },
                          ),
                        ),
                        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      barGroups: chart.asMap().entries.map((e) {
                        return BarChartGroupData(
                          x: e.key,
                          barRods: [
                            BarChartRodData(
                              toY: e.value.value,
                              color: _colorForMood(e.value.mood),
                              width: 18.w,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Color _colorForMood(String? mood) {
    switch (mood?.toUpperCase()) {
      case 'HAPPY':
        return const Color(0xFF4CAF50);
      case 'NEUTRAL':
        return const Color(0xFFFFC107);
      case 'SAD':
        return const Color(0xFFFF9800);
      case 'DEPRESSED':
        return const Color(0xFFF44336);
      default:
        return AppColors.primary;
    }
  }
}
