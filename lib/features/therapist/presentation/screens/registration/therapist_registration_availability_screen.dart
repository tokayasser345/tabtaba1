import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/features/therapist/presentation/screens/registration/therapist_registration_documents_screen.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

class TherapistRegistrationAvailabilityScreen extends StatefulWidget {
  const TherapistRegistrationAvailabilityScreen({super.key});

  @override
  State<TherapistRegistrationAvailabilityScreen> createState() => _TherapistRegistrationAvailabilityScreenState();
}

class _TherapistRegistrationAvailabilityScreenState extends State<TherapistRegistrationAvailabilityScreen> {
  bool worksAtClinic = false;

  final List<String> days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

  late final Map<String, bool> dayEnabled;
  late final Map<String, TimeOfDay> fromTime;
  late final Map<String, TimeOfDay> toTime;

  @override
  void initState() {
    super.initState();
    dayEnabled = {
      'Monday': true,
      'Tuesday': true,
      'Wednesday': true,
      'Thursday': false,
      'Friday': false,
      'Saturday': false,
      'Sunday': false,
    };
    fromTime = {
      'Monday': const TimeOfDay(hour: 9, minute: 0),
      'Tuesday': const TimeOfDay(hour: 9, minute: 0),
      'Wednesday': const TimeOfDay(hour: 10, minute: 0),
      'Thursday': const TimeOfDay(hour: 9, minute: 0),
      'Friday': const TimeOfDay(hour: 9, minute: 0),
      'Saturday': const TimeOfDay(hour: 9, minute: 0),
      'Sunday': const TimeOfDay(hour: 9, minute: 0),
    };
    toTime = {
      'Monday': const TimeOfDay(hour: 17, minute: 0),
      'Tuesday': const TimeOfDay(hour: 17, minute: 0),
      'Wednesday': const TimeOfDay(hour: 18, minute: 0),
      'Thursday': const TimeOfDay(hour: 17, minute: 0),
      'Friday': const TimeOfDay(hour: 17, minute: 0),
      'Saturday': const TimeOfDay(hour: 17, minute: 0),
      'Sunday': const TimeOfDay(hour: 17, minute: 0),
    };
  }

  Future<void> _pickTime(String day, bool isFrom) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isFrom ? fromTime[day]! : toTime[day]!,
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(colorScheme: const ColorScheme.light(primary: kGreen)),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        if (isFrom) {
          fromTime[day] = picked;
        } else {
          toTime[day] = picked;
        }
      });
    }
  }

  String _fmt(TimeOfDay t) {
    final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final m = t.minute.toString().padLeft(2, '0');
    final period = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$h:$m $period';
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: Column(
          children: [
            const TherapistRegistrationHeader(
              currentStep: 4,
              title: 'Professional Registration',
              titleIcon: Icons.work_outline,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.w),
                  margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Clinic question
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                        decoration: BoxDecoration(
                          color: kGreenLight,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(color: kGreen.withValues(alpha: 0.1)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.local_hospital_outlined, color: kGreen, size: 22.w),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Text(
                                'Do you work at a clinic?',
                                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.sp, color: kTextDark),
                              ),
                            ),
                            Row(
                              children: [
                                SegmentedButton<bool>(
                                  segments: const [
                                    ButtonSegment<bool>(
                                      value: true,
                                      label: Text('Yes'),
                                    ),
                                    ButtonSegment<bool>(
                                      value: false,
                                      label: Text('No'),
                                    ),
                                  ],
                                  selected: {worksAtClinic},
                                  onSelectionChanged: (Set<bool> newSelection) {
                                    setState(() {
                                      worksAtClinic = newSelection.first;
                                    });
                                  },
                                  style: SegmentedButton.styleFrom(
                                    selectedBackgroundColor: kGreen,
                                    selectedForegroundColor: Colors.white,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Row(
                        children: [
                          Icon(Icons.calendar_month, color: kGreen, size: 26.w),
                          SizedBox(width: 8.w),
                          Text('Session Availability', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: kTextDark)),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      ...days.map((day) => _DayAvailability(
                        day: day,
                        enabled: dayEnabled[day]!,
                        fromTime: _fmt(fromTime[day]!),
                        toTime: _fmt(toTime[day]!),
                        onToggle: (v) => setState(() => dayEnabled[day] = v),
                        onFromTap: () => _pickTime(day, true),
                        onToTap: () => _pickTime(day, false),
                      )),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: RegistrationBottomNavBar(
        onBack: () => Navigator.pop(context),
        onNext: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TherapistRegistrationDocumentsScreen()),
        ),
      ),
    );
  }
}

class _DayAvailability extends StatelessWidget {
  final String day;
  final bool enabled;
  final String fromTime;
  final String toTime;
  final ValueChanged<bool> onToggle;
  final VoidCallback onFromTap;
  final VoidCallback onToTap;

  const _DayAvailability({
    required this.day,
    required this.enabled,
    required this.fromTime,
    required this.toTime,
    required this.onToggle,
    required this.onFromTap,
    required this.onToTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                day,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: enabled ? kGreen : kTextGrey,
                ),
              ),
              const Spacer(),
              Checkbox(
                value: enabled,
                activeColor: kGreen,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                onChanged: (v) => onToggle(v!),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Text('FROM', style: TextStyle(fontSize: 11.sp, color: kTextGrey, letterSpacing: 1)),
          SizedBox(height: 4.h),
          GestureDetector(
            onTap: enabled ? onFromTap : null,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: const Color(0xFFE0EDE6)),
              ),
              child: Text(
                enabled ? fromTime : '--:-- --',
                style: TextStyle(fontSize: 14.sp, color: enabled ? kTextDark : kTextGrey),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text('TO', style: TextStyle(fontSize: 11.sp, color: kTextGrey, letterSpacing: 1)),
          SizedBox(height: 4.h),
          GestureDetector(
            onTap: enabled ? onToTap : null,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: const Color(0xFFE0EDE6)),
              ),
              child: Text(
                enabled ? toTime : '--:-- --',
                style: TextStyle(fontSize: 14.sp, color: enabled ? kTextDark : kTextGrey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
