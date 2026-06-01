import 'package:flutter/material.dart';

enum DeviceType { mobile, tablet, desktop, foldable }

class ResponsiveUtils {
  static double get mobileBreakpoint => 600;
  static double get tabletBreakpoint => 900;
  static double get desktopBreakpoint => 1200;

  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopBreakpoint) return DeviceType.foldable;
    if (width >= tabletBreakpoint) return DeviceType.desktop;
    if (width >= mobileBreakpoint) return DeviceType.tablet;
    return DeviceType.mobile;
  }

  static bool isMobile(BuildContext context) => getDeviceType(context) == DeviceType.mobile;
  static bool isTablet(BuildContext context) => getDeviceType(context) == DeviceType.tablet;
  static bool isDesktop(BuildContext context) => 
      getDeviceType(context) == DeviceType.desktop || getDeviceType(context) == DeviceType.foldable;
  static bool isLandscape(BuildContext context) => 
      MediaQuery.of(context).orientation == Orientation.landscape;

  static double getKeyboardHeight(BuildContext context) => 
      MediaQuery.of(context).viewInsets.bottom;

  static bool isKeyboardVisible(BuildContext context) => 
      MediaQuery.of(context).viewInsets.bottom > 0;
}