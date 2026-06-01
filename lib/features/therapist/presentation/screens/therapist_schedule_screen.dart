import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

// SCREEN 7: Therapist Schedule
class TherapistScheduleScreen extends StatefulWidget {
  const TherapistScheduleScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  State<TherapistScheduleScreen> createState() =>
      _TherapistScheduleScreenState();
}

class _TherapistScheduleScreenState extends State<TherapistScheduleScreen> {
  int selectedDayIndex = 0; // 0 يعني اليوم
  int selectedFilter = 0;

  final List<String> filters = ['All', 'Video', 'Chat', 'Voice'];

  // توليد قائمة الأيام (30 يوم قادم) عشان تعمل سكرول
  final List<DateTime> _daysList = List.generate(
    30,
    (index) => DateTime.now().add(Duration(days: index)),
  );

  List<Map<String, dynamic>> get filteredSessions {
    if (selectedFilter == 0) return allSessions;
    final filterType = filters[selectedFilter];
    return allSessions
        .where((s) => s['sessionType'].toString().contains(filterType))
        .toList();
  }

  final List<Map<String, dynamic>> allSessions = [
    {
      'name': 'Ahmed Mohammed',
      'type': 'Initial Consultation',
      'time': '09:00 AM',
      'duration': '50 mins',
      'sessionType': 'Video Call',
      'actionLabel': 'Start Session',
      'isChat': false,
    },
    {
      'name': 'Sara Khalid',
      'type': 'Weekly Follow-up',
      'time': '11:30 AM',
      'duration': '40 mins',
      'sessionType': 'Chat Session',
      'actionLabel': 'Open Chat',
      'isChat': true,
    },
    {
      'name': 'Omar Sami',
      'type': 'Therapy Session',
      'time': '02:00 PM',
      'duration': '45 mins',
      'sessionType': 'Video Call',
      'actionLabel': 'Start Session',
      'isChat': false,
    },
    {
      'name': 'Mona Ali',
      'type': 'Consultation',
      'time': '04:00 PM',
      'duration': '30 mins',
      'sessionType': 'Chat Session',
      'actionLabel': 'Open Chat',
      'isChat': true,
    },
    {
      'name': 'Yousef Hassan',
      'type': 'Follow-up',
      'time': '05:30 PM',
      'duration': '40 mins',
      'sessionType': 'Video Call',
      'actionLabel': 'Start Session',
      'isChat': false,
    },
  ];

  // دالة لفتح الجلسة
  void _openSession(Map<String, dynamic> session) {
    final bool isChat = session['isChat'] == true;

    if (isChat) {
      Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => const MessagesScreen(isTherapist: true),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ActiveSessionScreen(
          patientName: session['name']?.toString() ?? '',
          sessionTitle: session['type']?.toString() ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    DateTime today = DateTime.now();
    String currentMonthYear = DateFormat('MMMM yyyy').format(today);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            currentMonthYear,
                            style: const TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 13,
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.calendar_month,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Your Weekly\nSchedule',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ✅ Week days Scrollable List (بتبدأ من اليوم وبتعمل سكرول)
                      SizedBox(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _daysList.length,
                          itemBuilder: (context, index) {
                            DateTime date = _daysList[index];
                            String dayName = DateFormat('E').format(date);
                            String dayNumber = DateFormat('d').format(date);
                            bool isSelected = selectedDayIndex == index;

                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: _DayChip(
                                label: dayName,
                                day: dayNumber,
                                selected: isSelected,
                                onTap: () =>
                                    setState(() => selectedDayIndex = index),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Filters
                      SizedBox(
                        height: 40,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: filters.length,
                          itemBuilder: (context, index) {
                            final selected = index == selectedFilter;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => selectedFilter = index),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? AppColors.primary
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: selected
                                          ? AppColors.primary
                                          : AppColors.border,
                                    ),
                                  ),
                                  child: Text(
                                    filters[index],
                                    style: TextStyle(
                                      color: selected
                                          ? Colors.white
                                          : AppColors.textGrey,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      if (filteredSessions.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.border,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                color: AppColors.textGrey,
                                size: 32,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'No sessions scheduled.',
                                style: TextStyle(color: AppColors.textGrey),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'View Available Slots',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        ...filteredSessions.map(
                          (session) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            // ✅ شلت الـ GestureDetector من برا الكارت
                            child: _ScheduleSessionCard(
                              name: session['name'],
                              type: session['type'],
                              time: session['time'],
                              duration: session['duration'],
                              sessionType: session['sessionType'],
                              actionLabel: session['actionLabel'],
                              isChat: session['isChat'],
                              onTapAction: () =>
                                  _openSession(session), // ببعث الدالة للكارت
                            ),
                          ),
                        ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
              if (!widget.hideBottomNav) buildBottomNav(context, 1),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Add Availability',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  final String label;
  final String day;
  final bool selected;
  final VoidCallback onTap;

  const _DayChip({
    required this.label,
    required this.day,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white70 : AppColors.textGrey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              day,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.textDark,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScheduleSessionCard extends StatelessWidget {
  final String name;
  final String type;
  final String time;
  final String duration;
  final String sessionType;
  final String actionLabel;
  final bool isChat;
  final VoidCallback onTapAction; // ✅ أضفت الدالة هنا

  const _ScheduleSessionCard({
    required this.name,
    required this.type,
    required this.time,
    required this.duration,
    required this.sessionType,
    required this.actionLabel,
    required this.onTapAction, // ✅ مطلوبة الآن
    this.isChat = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.primaryLight,
                child: const Icon(Icons.person, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      type,
                      style: const TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    time,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    duration,
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      isChat
                          ? Icons.chat_bubble_outline
                          : Icons.videocam_outlined,
                      color: AppColors.primary,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      sessionType,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // ✅ حطيت الـ GestureDetector هنا على النص بس
              GestureDetector(
                onTap: onTapAction,
                child: Text(
                  actionLabel,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
