import 'package:flutter/material.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

/// Keeps all patient tabs in memory via [IndexedStack] so switching the bottom
/// bar does not push/replace routes (fast, state preserved).
class PatientTabsShell extends StatefulWidget {
  const PatientTabsShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<PatientTabsShell> createState() => _PatientTabsShellState();
}

class _PatientTabsShellState extends State<PatientTabsShell> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: IndexedStack(
        index: _index,
        children: [
          PatientHomeScreen(
            hideBottomNav: true,
            onOpenRelaxTab: () => setState(() => _index = 4),
          ),
          const PatientCalendarScreen(hideBottomNav: true),
          const TherapistsListScreen(hideBottomNav: true),
          const ChatScreen(hideBottomNav: true),
          const RelaxScreen(hideBottomNav: true),
          const StatsScreen(hideBottomNav: true),
          const PatientProfileScreen(hideBottomNav: true),
        ],
      ),
      bottomNavigationBar: buildBottomNav(
        context,
        _index,
        isTherapist: false,
        onTabSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}

/// Same pattern for therapist flows.
class TherapistTabsShell extends StatefulWidget {
  const TherapistTabsShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<TherapistTabsShell> createState() => _TherapistTabsShellState();
}

class _TherapistTabsShellState extends State<TherapistTabsShell> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: IndexedStack(
        index: _index,
        children: [
          TherapistHomeScreen(
            hideBottomNav: true,
            onOpenScheduleTab: () => setState(() => _index = 1),
          ),
          const TherapistScheduleScreen(hideBottomNav: true),
          const MessagesScreen(isTherapist: true, hideBottomNav: true),
          const EarningsScreen(hideBottomNav: true),
          const TherapistProfileScreen(hideBottomNav: true),
        ],
      ),
      bottomNavigationBar: buildBottomNav(
        context,
        _index,
        isTherapist: true,
        onTabSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}
