import 'package:flutter/material.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

/// Shared bottom nav wrapper so screens just call this widget.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    this.hide = false,
    this.isTherapist = false,
  });

  final int currentIndex;
  final bool hide;
  final bool isTherapist;

  @override
  Widget build(BuildContext context) {
    if (hide) return const SizedBox.shrink();
    return buildBottomNav(context, currentIndex, isTherapist: isTherapist);
  }
}
