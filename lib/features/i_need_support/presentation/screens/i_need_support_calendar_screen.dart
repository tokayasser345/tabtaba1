import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/shared_widgets.dart';

class PatientCalendarScreen extends StatefulWidget {
  const PatientCalendarScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  State<PatientCalendarScreen> createState() => _PatientCalendarScreenState();
}

class _PatientCalendarScreenState extends State<PatientCalendarScreen> {
  DateTime _currentMonth = DateTime.now();
  late DateTime _today;

  /// Data Structure for Activity Dots:
  /// A Map where the key is a date string 'YYYY-MM-DD' 
  /// and the value is an integer representing the activity type:
  /// 1: Completed Activities (Green Dot)
  /// 2: High Mood Check-in (Brown/Gold Dot)
  /// 3: Session Recorded (Blue Dot)
  final Map<String, int> _activities = {};

  @override
  void initState() {
    super.initState();
    _today = DateTime.now();
    _initializeSampleActivities();
  }

  void _initializeSampleActivities() {
    final now = DateTime.now();
    // Generating some dummy data for the current month
    for (int i = 1; i <= 28; i++) {
      final date = DateTime(now.year, now.month, i);
      final key = _formatDateKey(date);
      if (i % 3 == 0) {
        _activities[key] = 1;
      } else if (i % 5 == 0) {
        _activities[key] = 2;
      } else if (i % 7 == 0) {
        _activities[key] = 3;
      }
    }
  }

  String _formatDateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  bool _isToday(DateTime date) {
    return date.year == _today.year &&
        date.month == _today.month &&
        date.day == _today.day;
  }

  List<DateTime> _getDaysInMonth(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);
    final days = <DateTime>[];

    // Days from previous month to fill the first row
    final firstWeekday = firstDay.weekday; 
    for (int i = firstWeekday - 1; i > 0; i--) {
      days.add(firstDay.subtract(Duration(days: i)));
    }

    // Days of the current month
    for (int i = 1; i <= lastDay.day; i++) {
      days.add(DateTime(month.year, month.month, i));
    }

    // Days from next month to complete the 6-week grid (42 cells)
    final remainingDays = 42 - days.length; 
    for (int i = 1; i <= remainingDays; i++) {
      days.add(lastDay.add(Duration(days: i)));
    }
    return days;
  }

  void _previousMonth() => setState(() => _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1));
  void _nextMonth() => setState(() => _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1));

  @override
  Widget build(BuildContext context) {
    final days = _getDaysInMonth(_currentMonth);
    final monthName = DateFormat('MMMM yyyy').format(_currentMonth);

    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            decoration: const BoxDecoration(
              gradient: AppColors.verticalBackgroundGradient,
            ),
            child: SafeArea(
              child: Column(
                children: [
                  _buildHeaderLogo(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildCalendarCard(monthName, days),
                          SizedBox(height: 20.h),
                          _buildWeeklyIntensityCard(),
                          SizedBox(height: 100.h), 
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: widget.hideBottomNav ? null : buildBottomNav(context, 1, isTherapist: false),
        ),
        Positioned(
          right: 16.w, 
          bottom: widget.hideBottomNav ? 16.h : 110.h, 
          child: buildAIChatButton(context),
        ),
      ],
    );
  }

  Widget _buildHeaderLogo() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          Image.asset(
            AppAssets.logo,
            height: 142.h,
            filterQuality: FilterQuality.high,
            isAntiAlias: true,
            errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
          ),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }

  Widget _buildCalendarCard(String monthName, List<DateTime> days) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_month_outlined, color: Color(0xFF006B2B), size: 20),
                  SizedBox(width: 8.w),
                  Text(
                    monthName,
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left, size: 28),
                    onPressed: _previousMonth,
                    color: const Color(0xff181C22),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, size: 28),
                    onPressed: _nextMonth,
                    color: const Color(0xff181C22),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 8.h),
          _buildWeekdayHeaders(),
          SizedBox(height: 15.h),
          _buildCalendarGrid(days),
          SizedBox(height: 24.h),
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildWeekdayHeaders() {
    final List<String> weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: weekdays.map((day) => _buildDayHeader(day)).toList(),
    );
  }

  Widget _buildDayHeader(String day) {
    return SizedBox(
      width: 40.w,
      child: Text(
        day,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold, color: const Color(0xff717785)),
      ),
    );
  }

  Widget _buildCalendarGrid(List<DateTime> days) {
    return Column(
      children: List.generate(6, (weekIndex) {
        final weekStart = weekIndex * 7;
        return Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (dayIndex) {
              final day = days[weekStart + dayIndex];
              final isCurrentMonth = day.month == _currentMonth.month;
              final activity = _activities[_formatDateKey(day)] ?? 0;
              return _buildDayCell(
                day.day,
                isPrevMonth: !isCurrentMonth,
                isToday: _isToday(day),
                hasActivity: activity,
              );
            }),
          ),
        );
      }),
    );
  }

  Widget _buildDayCell(int day, {required bool isPrevMonth, required bool isToday, required int hasActivity}) {
    Color? activityColor;
    if (hasActivity == 1) {
      activityColor = const Color(0xFF4CAF50); // Green
    } else if (hasActivity == 2) {
      activityColor = const Color(0xFF8B7355); // Brown
    } else if (hasActivity == 3) {
      activityColor = const Color(0xFF4A90E2); // Blue
    }

    return Container(
      width: 40.w,
      height: 60.h,
      decoration: BoxDecoration(
        border: isToday ? Border.all(color: const Color(0xFF4CAF50), width: 2) : null,
        borderRadius: BorderRadius.circular(10.r),
        color: isToday ? const Color(0xFF4CAF50).withValues(alpha: 0.1) : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day.toString(),
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: isToday ? FontWeight.bold : FontWeight.w500,
              color: isPrevMonth ? const Color(0x4D717785) : const Color(0xff181C22),
            ),
          ),
          // Dot right under the number
          if (hasActivity > 0 && !isPrevMonth) ...[
            SizedBox(height: 4.h),
            Container(
              width: 5.w,
              height: 5.w,
              decoration: BoxDecoration(
                color: activityColor,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLegendItem('Completed Activities', const Color(0xFF4CAF50)),
        SizedBox(height: 8.h),
        _buildLegendItem('High Mood Check-in', const Color(0xFF8B7355)),
        SizedBox(height: 8.h),
        _buildLegendItem('Session Recorded', const Color(0xFF4A90E2)),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(width: 8.w, height: 8.w, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        SizedBox(width: 8.w),
        Text(label, style: TextStyle(fontSize: 12.sp, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildWeeklyIntensityCard() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('This Week', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black87)),
          SizedBox(height: 24.h),
          SizedBox(
            height: 100.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _buildWeeklyIntensityBars(),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildWeeklyIntensityBars() {
    final now = DateTime.now();
    final weekday = now.weekday;
    final weekStart = now.subtract(Duration(days: weekday - 1));
    return List.generate(7, (index) {
      final day = weekStart.add(Duration(days: index));
      final activity = _activities[_formatDateKey(day)] ?? 0;
      final heightRatio = activity > 0 ? (0.3 + (activity * 0.2)) : 0.2;
      return _buildIntensityBar(heightRatio, DateFormat('E').format(day).substring(0, 1), isToday: _isToday(day), hasActivity: activity > 0);
    });
  }

  Widget _buildIntensityBar(double heightRatio, String day, {bool isToday = false, bool hasActivity = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 12.w,
          height: 70.h * heightRatio,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: isToday
                  ? [const Color(0xFF4CAF50).withValues(alpha: 0.5), const Color(0xFF2E7D32)]
                  : hasActivity
                      ? [const Color(0xFF4CAF50).withValues(alpha: 0.3), const Color(0xFF4CAF50)]
                      : [Colors.grey[300]!, Colors.grey[400]!],
            ),
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        SizedBox(height: 8.h),
        Text(day, style: TextStyle(fontSize: 10.sp, color: isToday ? const Color(0xFF2E7D32) : Colors.grey[500], fontWeight: isToday ? FontWeight.bold : FontWeight.w500)),
      ],
    );
  }
}
