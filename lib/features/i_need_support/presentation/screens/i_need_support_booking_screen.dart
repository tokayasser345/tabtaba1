import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/i_need_support/presentation/screens/i_need_support_booking_success_screen.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tabtaba/l10n/app_localizations.dart';

/// Local fallback model (data/services layer is not present in this repository checkout).
class AvailableSlotModel {
  final int id;
  final String startTime;
  final int price;
  final String formattedTime;
  final bool isBooked;

  const AvailableSlotModel({
    required this.id,
    required this.startTime,
    required this.price,
    required this.formattedTime,
    required this.isBooked,
  });
}

/// Local fallback command for compilation.
class CreateAppointmentCommand {
  final String dateTime;
  final String sessionType;
  final int durationMinutes;
  final String locationMode;
  final int price;
  final int patientId;
  final int doctorId;

  const CreateAppointmentCommand({
    required this.dateTime,
    required this.sessionType,
    required this.durationMinutes,
    required this.locationMode,
    required this.price,
    required this.patientId,
    required this.doctorId,
  });
}

class INeedSupportBookingScreen extends StatefulWidget {
  final int doctorId;
  final String therapistGuid;
  final String doctorName;

  const INeedSupportBookingScreen({
    super.key,
    required this.doctorId,
    required this.therapistGuid,
    required this.doctorName,
  });

  @override
  State<INeedSupportBookingScreen> createState() =>
      _INeedSupportBookingScreenState();
}

class _INeedSupportBookingScreenState extends State<INeedSupportBookingScreen> {
  bool _isLoadingSlots = false;
  bool _isBooking = false;
  final List<AvailableSlotModel> _availableSlots = [];
  AvailableSlotModel? _selectedSlot;
  String? _selectedReminder;
  late DateTime _selectedDate;
  late DateTime _viewDate;

  // بيانات وهمية للتذكير
  final List<String> _reminders = [
    '30 Minit',
    '40 Minit',
    '25 Minit',
    '10 Minit',
    '35 Minit',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _viewDate = DateTime(_selectedDate.year, _selectedDate.month);
    _fetchAvailableSlots(_selectedDate);
  }

  void _fetchAvailableSlots(DateTime date) async {
    final t = AppLocalizations.of(context)!;
    setState(() {
      _isLoadingSlots = true;
      _selectedSlot = null;
      _availableSlots.clear();
    });

    // Mocked in-memory loading
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    setState(() {
      _availableSlots..addAll([
        AvailableSlotModel(
          id: 1,
          startTime: date.toIso8601String(),
          price: 200,
          formattedTime: '10:00 AM',
          isBooked: false,
        ),
        AvailableSlotModel(
          id: 2,
          startTime: date.toIso8601String(),
          price: 200,
          formattedTime: '12:00 AM',
          isBooked: false,
        ),
        AvailableSlotModel(
          id: 3,
          startTime: date.toIso8601String(),
          price: 200,
          formattedTime: '02:00 PM',
          isBooked: false,
        ),
      ]);
      _isLoadingSlots = false;
    });

    // Use t to ensure localized keys exist in build; no-op otherwise.
    t.availableTime;
  }

  void _changeMonth(int offset) {
    setState(() {
      _viewDate = DateTime(_viewDate.year, _viewDate.month + offset);
    });
  }

  List<DateTime?> _generateCalendarDays() {
    final daysInMonth = DateTime(_viewDate.year, _viewDate.month + 1, 0).day;
    final firstDayWeekday = DateTime(
      _viewDate.year,
      _viewDate.month,
      1,
    ).weekday;
    int leadingEmptySlots = firstDayWeekday - 1;

    List<DateTime?> days = List<DateTime?>.filled(
      leadingEmptySlots,
      null,
      growable: true,
    );
    for (int i = 1; i <= daysInMonth; i++) {
      days.add(DateTime(_viewDate.year, _viewDate.month, i));
    }
    return days;
  }

  Future<void> _confirmBooking() async {
    final t = AppLocalizations.of(context)!;

    if (_selectedSlot == null || _selectedReminder == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.pleaseSelectTimeAndReminder)));
      return;
    }

    setState(() => _isBooking = true);

    await Future.delayed(const Duration(milliseconds: 700));

    if (!mounted) return;
    setState(() => _isBooking = false);

    // Mock success always.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => BookingSuccessScreen(
          doctorName: widget.doctorName,
          sessionDate: _selectedDate,
          sessionTime: _selectedSlot!.formattedTime,
          durationMinutes: 45,
        ),
      ),
    );
  }

  Widget _buildShimmerSlots() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Wrap(
        spacing: 12.w,
        runSpacing: 12.h,
        children: List.generate(
          5,
          (index) => Container(
            width: 80.w,
            height: 80.w,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final calendarDays = _generateCalendarDays();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                SizedBox(height: 10.h),
                // Custom AppBar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.textDark,
                        size: 20,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'Appointment',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                    Image.asset(
                      AppAssets.logo,
                      height: 50.h,
                      fit: BoxFit.contain,
                    ), // ✅ تم تعديل الحجم ليكون متناسق
                  ],
                ),
                SizedBox(height: 20.h),

                // Calendar Card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF006E2C),
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(10.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat('MMMM yyyy').format(_viewDate),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.chevron_left,
                                    color: Colors.white,
                                  ),
                                  onPressed: () => _changeMonth(-1),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.chevron_right,
                                    color: Colors.white,
                                  ),
                                  onPressed: () => _changeMonth(1),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDEDED),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(16.r),
                            bottomRight: Radius.circular(16.r),
                          ),
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 12.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children:
                                    [
                                      'Mo',
                                      'Tu',
                                      'We',
                                      'Th',
                                      'Fr',
                                      'Sa',
                                      'Su',
                                    ].map((d) {
                                      return SizedBox(
                                        width: 40.w,
                                        child: Text(
                                          d,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: AppColors.textDark,
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Divider(
                              color: Colors.grey.shade300,
                              thickness: 1,
                              height: 1,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 16.h,
                              ),
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 7,
                                      mainAxisSpacing: 4.h,
                                      crossAxisSpacing: 4.w,
                                    ),
                                itemCount: calendarDays.length,
                                itemBuilder: (context, index) {
                                  final date = calendarDays[index];
                                  if (date == null)
                                    return const SizedBox.shrink();

                                  bool isSelected =
                                      _selectedDate.year == date.year &&
                                      _selectedDate.month == date.month &&
                                      _selectedDate.day == date.day;
                                  bool isToday =
                                      DateTime.now().year == date.year &&
                                      DateTime.now().month == date.month &&
                                      DateTime.now().day == date.day;

                                  return GestureDetector(
                                    onTap: () {
                                      setState(() => _selectedDate = date);
                                      _fetchAvailableSlots(date);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(0xFF006E2C)
                                            : Colors.transparent,
                                        shape: BoxShape.circle,
                                        border: isToday && !isSelected
                                            ? Border.all(
                                                color: const Color(
                                                  0xFF006E2C,
                                                ).withValues(alpha: 0.3),
                                                width: 1.5,
                                              )
                                            : null,
                                      ),
                                      child: Center(
                                        child: Text(
                                          '${date.day}',
                                          style: TextStyle(
                                            color: isSelected
                                                ? Colors.white
                                                : AppColors.textDark,
                                            fontWeight: isSelected || isToday
                                                ? FontWeight.bold
                                                : FontWeight.w500,
                                            fontSize: 13.sp,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),

                // Time & Reminder Card
                Container(
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24.r),
                      topRight: Radius.circular(24.r),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.availableTime,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      _isLoadingSlots
                          ? _buildShimmerSlots()
                          : _availableSlots.isEmpty
                          ? Text(
                              t.noDataYet,
                              style: const TextStyle(color: Colors.grey),
                            )
                          : Wrap(
                              spacing: 12.w,
                              runSpacing: 12.h,
                              children: _availableSlots.map((slot) {
                                final isSelected = _selectedSlot?.id == slot.id;
                                return GestureDetector(
                                  onTap: () {
                                    if (!slot.isBooked) {
                                      setState(() => _selectedSlot = slot);
                                    }
                                  },
                                  child: Container(
                                    width: 80.w,
                                    height: 80.w,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? const Color(0xFF006B2B)
                                          : (slot.isBooked
                                                ? Colors.grey.shade300
                                                : AppColors.successGreen
                                                      .withValues(alpha: 0.1)),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        slot.formattedTime,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: isSelected
                                              ? Colors.white
                                              : (slot.isBooked
                                                    ? Colors.grey
                                                    : const Color(0xFF064E3B)),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                      SizedBox(height: 24.h),
                      Text(
                        t.reminderMeBefore,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Wrap(
                        spacing: 12.w,
                        runSpacing: 12.h,
                        children: _reminders.map((r) {
                          final isSelected = _selectedReminder == r;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedReminder = r),
                            child: Container(
                              width: 70.w,
                              height: 70.w,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF006B2B)
                                    : AppColors.successGreen.withValues(
                                        alpha: 0.1,
                                      ),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  r,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF006B2B),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 24.h),
                      SizedBox(
                        width: double.infinity,
                        height: 54.h,
                        child: ElevatedButton(
                          onPressed: _isBooking ? null : _confirmBooking,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF006E2C),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            elevation: 0,
                          ),
                          child: _isBooking
                              ? SizedBox(
                                  height: 20.h,
                                  width: 20.h,
                                  child: const CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  t.confirm,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
