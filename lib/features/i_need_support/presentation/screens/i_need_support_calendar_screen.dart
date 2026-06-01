import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/shared_widgets.dart';

// SCREEN 15: Calendar Screen (Dynamic - Shows Actual Today)
class PatientCalendarScreen extends StatefulWidget {
  const PatientCalendarScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  State<PatientCalendarScreen> createState() => _PatientCalendarScreenState();
}

class _PatientCalendarScreenState extends State<PatientCalendarScreen> {
  DateTime _currentMonth = DateTime.now();
  late DateTime _today;

  // Calendar data with activity indicators (يمكن ربطها بـ Backend لاحقاً)
  // المفتاح: تاريخ بصيغة 'YYYY-MM-DD', القيمة: نوع النشاط
  final Map<String, int> _activities = {};

  @override
  void initState() {
    super.initState();
    _today = DateTime.now();
    _initializeSampleActivities();
  }

  // دالة لتهيئة بيانات تجريبية للأنشطة (للعرض فقط)
  void _initializeSampleActivities() {
    final now = DateTime.now();
    // إضافة أنشطة لأيام عشوائية في الشهر الحالي
    for (int i = 1; i <= 28; i++) {
      final date = DateTime(now.year, now.month, i);
      final key = _formatDateKey(date);
      // توزيع عشوائي للأنشطة
      if (i % 3 == 0) {
        _activities[key] = 1; // Completed (green)
      } else if (i % 5 == 0) {
        _activities[key] = 2; // High mood (brown)
      } else if (i % 7 == 0) {
        _activities[key] = 3; // Session (blue)
      }
    }
  }

  // تنسيق التاريخ كمفتاح: '2023-10-15'
  String _formatDateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // التحقق إذا كان التاريخ هو اليوم
  bool _isToday(DateTime date) {
    return date.year == _today.year &&
        date.month == _today.month &&
        date.day == _today.day;
  }

  // الحصول على قائمة الأيام للشهر المعروض
  List<DateTime> _getDaysInMonth(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);

    final days = <DateTime>[];

    // إضافة أيام من الشهر السابق لملء أول أسبوع
    final firstWeekday = firstDay.weekday; // 1 = Monday, 7 = Sunday
    for (int i = firstWeekday - 1; i > 0; i--) {
      days.add(firstDay.subtract(Duration(days: i)));
    }

    // إضافة أيام الشهر الحالي
    for (int i = 1; i <= lastDay.day; i++) {
      days.add(DateTime(month.year, month.month, i));
    }

    // إضافة أيام من الشهر التالي لملء آخر أسبوع
    final remainingDays = 42 - days.length; // 6 أسابيع × 7 أيام
    for (int i = 1; i <= remainingDays; i++) {
      days.add(lastDay.add(Duration(days: i)));
    }

    return days;
  }

  // التنقل للشهر السابق
  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
    });
  }

  // التنقل للشهر التالي
  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
    });
  }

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
                  // Logo
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/logo/logo.png',
                          height: 142,
                          filterQuality: FilterQuality.high,
                          isAntiAlias: true,
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Calendar Card
                          Container(
                            padding: const EdgeInsets.all(20),
                            // decoration: BoxDecoration(
                            // color: Colors.white,
                            // borderRadius: BorderRadius.circular(30),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black.withOpacity(0.05),
                            //     blurRadius: 10,
                            //     offset: const Offset(0, 5),
                            //   ),
                            // ],
                            // ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header with Month Navigation
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.calendar_month_outlined,
                                          color: Color(0xFF006B2B),
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          monthName,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.chevron_left,
                                            size: 28,
                                          ),
                                          onPressed: _previousMonth,
                                          color: Color(0xff181C22),
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.chevron_right,
                                            size: 28,
                                          ),
                                          onPressed: _nextMonth,
                                          color: Color(0xff181C22),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Days of Week Headers
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    _buildDayHeader('MON'),
                                    _buildDayHeader('TUE'),
                                    _buildDayHeader('WED'),
                                    _buildDayHeader('THU'),
                                    _buildDayHeader('FRI'),
                                    _buildDayHeader('SAT'),
                                    _buildDayHeader('SUN'),
                                  ],
                                ),
                                const SizedBox(height: 15),

                                // Calendar Grid - 6 weeks × 7 days
                                ...List.generate(6, (weekIndex) {
                                  final weekStart = weekIndex * 7;
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: List.generate(7, (dayIndex) {
                                        final day = days[weekStart + dayIndex];
                                        final isCurrentMonth =
                                            day.month == _currentMonth.month;
                                        final isToday = _isToday(day);
                                        final activity =
                                            _activities[_formatDateKey(day)] ??
                                            0;

                                        return _buildDayCell(
                                          day.day,
                                          isPrevMonth: !isCurrentMonth,
                                          isToday: isToday,
                                          hasActivity: activity,
                                          isSelected: isToday,
                                        );
                                      }),
                                    ),
                                  );
                                }),

                                const SizedBox(height: 24),

                                // Legend
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildLegendItem(
                                      'Completed Activities',
                                      const Color(0xFF4CAF50),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      'High Mood Check-in',
                                      const Color(0xFF8B7355),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      'Session Recorded',
                                      const Color(0xFF4A90E2),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Weekly Intensity Card (for current week)
                          Container(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'This Week',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  height: 100,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: _buildWeeklyIntensityBars(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox.shrink(),
                  if (!widget.hideBottomNav) const SizedBox.shrink(),
                ],
              ),
            ),
          ),
        ),
        Positioned(right: 16, bottom: 100, child: buildAIChatButton(context)),
      ],
    );
  }

  // Build intensity bars for current week (Mon-Sun)
  List<Widget> _buildWeeklyIntensityBars() {
    final now = DateTime.now();
    final weekday = now.weekday; // 1 = Monday
    final weekStart = now.subtract(Duration(days: weekday - 1));

    return List.generate(7, (index) {
      final day = weekStart.add(Duration(days: index));
      final activity = _activities[_formatDateKey(day)] ?? 0;
      final heightRatio = activity > 0 ? (0.3 + (activity * 0.2)) : 0.2;
      final isToday = _isToday(day);

      return _buildIntensityBar(
        heightRatio,
        DateFormat('E').format(day).substring(0, 1),
        isToday: isToday,
        hasActivity: activity > 0,
      );
    });
  }

  Widget _buildDayHeader(String day) {
    return Text(
      day,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Color(0xff717785),
      ),
    );
  }

  Widget _buildDayCell(
    int day, {
    required bool isPrevMonth,
    required bool isToday,
    required int hasActivity,
    required bool isSelected,
  }) {
    Color? activityColor;
    if (hasActivity == 1) {
      activityColor = const Color(0xFF4CAF50);
    } else if (hasActivity == 2) {
      activityColor = const Color(0xFF8B7355);
    } else if (hasActivity == 3) {
      activityColor = const Color(0xFF4A90E2);
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          // selection logic placeholder
        });
      },
      child: Container(
        width: 40,
        height: 60,
        decoration: BoxDecoration(
          border: isToday
              ? Border.all(color: const Color(0xFF4CAF50), width: 2)
              : isSelected
              ? Border.all(color: const Color(0xFF4CAF50), width: 1.5)
              : null,
          borderRadius: BorderRadius.circular(10),
          color: isToday ? const Color(0xFF4CAF50).withValues(alpha: 0.1) : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day.toString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: isToday
                    ? FontWeight.bold
                    : (isSelected ? FontWeight.bold : FontWeight.w500),
                color: isPrevMonth
                    ? Color(0x4D717785)
                    : (isToday || isSelected)
                    ? const Color(0xFF4CAF50)
                    : Color(0xff181C22),
              ),
            ),
            if (hasActivity > 0 && !isPrevMonth) ...[
              const SizedBox(height: 4),
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: activityColor,
                  shape: BoxShape.circle,
                  boxShadow: isToday
                      ? [BoxShadow(color: activityColor!, blurRadius: 4)]
                      : null,
                ),
              ),
            ],
            if (isToday) ...[
              const SizedBox(height: 2),
              const Text(
                '•',
                style: TextStyle(
                  color: Color(0xFF4CAF50),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildIntensityBar(
    double heightRatio,
    String day, {
    bool isToday = false,
    bool hasActivity = false,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 8,
          height: 60 * heightRatio,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: isToday
                  ? [
                      const Color(0xFF4CAF50).withValues(alpha: 0.5),
                      const Color(0xFF2E7D32),
                    ]
                  : hasActivity
                  ? [
                      const Color(0xFF4CAF50).withValues(alpha: 0.3),
                      const Color(0xFF4CAF50),
                    ]
                  : [Colors.grey[300]!, Colors.grey[400]!],
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: TextStyle(
            fontSize: 10,
            color: isToday ? const Color(0xFF2E7D32) : Colors.grey[500],
            fontWeight: isToday ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
