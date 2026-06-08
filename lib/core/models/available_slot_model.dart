/// GET /api/Schedules/available-slots — AvailableSlotsResponse (PDF Page 9).
class AvailableSlotsResponse {
  const AvailableSlotsResponse({
    required this.selectedDate,
    required this.slotGroups,
  });

  final String selectedDate;
  final List<SlotGroup> slotGroups;

  factory AvailableSlotsResponse.fromJson(Map<String, dynamic> json) {
    final groupsRaw = json['SlotGroups'] ?? json['slotGroups'] ?? json;
    List<SlotGroup> groups = [];

    if (groupsRaw is List) {
      groups = groupsRaw
          .whereType<Map>()
          .map((e) => SlotGroup.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }

    return AvailableSlotsResponse(
      selectedDate:
          (json['SelectedDate'] ?? json['selectedDate'] ?? '').toString(),
      slotGroups: groups,
    );
  }

  List<AvailableSlotModel> get allSlots =>
      slotGroups.expand((g) => g.slots).toList();
}

class SlotGroup {
  const SlotGroup({required this.label, required this.slots});

  final String label;
  final List<AvailableSlotModel> slots;

  factory SlotGroup.fromJson(Map<String, dynamic> json) {
    final slotsRaw = json['Slots'] ?? json['slots'] ?? [];
    return SlotGroup(
      label: (json['Label'] ?? json['label'] ?? '').toString(),
      slots: slotsRaw is List
          ? slotsRaw
              .whereType<Map>()
              .map((e) => AvailableSlotModel.fromJson(
                    Map<String, dynamic>.from(e),
                  ))
              .toList()
          : [],
    );
  }
}

class AvailableSlotModel {
  const AvailableSlotModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.isBooked,
    required this.price,
  });

  final int id;
  final String startTime;
  final String endTime;
  final bool isBooked;
  final double price;

  factory AvailableSlotModel.fromJson(Map<String, dynamic> json) {
    return AvailableSlotModel(
      id: _int(json['Id'] ?? json['id']),
      startTime: (json['StartTime'] ?? json['startTime'] ?? '').toString(),
      endTime: (json['EndTime'] ?? json['endTime'] ?? '').toString(),
      isBooked: json['IsBooked'] ?? json['isBooked'] ?? false,
      price: _dbl(json['Price'] ?? json['price']),
    );
  }

  static int _int(dynamic v) {
    if (v is int) return v;
    return int.tryParse(v?.toString() ?? '') ?? 0;
  }

  static double _dbl(dynamic v) {
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '') ?? 0;
  }

  String get formattedTime {
    if (startTime.isEmpty) return '';
    try {
      final date = DateTime.parse(startTime);
      final hour =
          date.hour > 12 ? date.hour - 12 : (date.hour == 0 ? 12 : date.hour);
      final period = date.hour >= 12 ? 'PM' : 'AM';
      final minute = date.minute.toString().padLeft(2, '0');
      return '$hour:$minute $period';
    } catch (_) {
      return startTime;
    }
  }
}
