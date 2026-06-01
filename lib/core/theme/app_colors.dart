import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ─── Primary Colors ─────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF30C45D);
  static const Color primaryLight = Color(0xFFE8F5EC);
  static const Color primaryDark = Color(0xFF145F2C);

  // ─── Secondary Colors ───────────────────────────────────────────────────────
  static const Color orange = Color(0xFFFF9800);
  static const Color green = Color(0xFF30C45D);
  static const Color darkgreen = Color(0xFF3C6600);
  static const Color blue = Color(0xFF4A90D9);
  static const Color purple = Color(0xFF7B61FF);

  // ─── Background Colors ─────────────────────────────────────────────────────
  static const Color lightBg = Color(0xFFF4F7F4);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5F5E8);
  static const Color white = Color(0xFFFFFFFF);
  static const Color greyBg = Color(0xFFF2F5F8);
  static const Color greyBg2 = Color(0xFFF0F2F0);
  static const Color greyBg3 = Color(0xFFF0F0F0);
  static const Color greyBg4 = Color(0xFFEAEAEA);

  // ─── Gradient Background Colors ────────────────────────────────────────────
  static const Color gradientTop = Color(0xFFFDFBFF);
  static const Color gradientMiddle = Color(0xFFEAF6FF);
  static const Color gradientBottom = Color(0xFFFFF6E9);

  // ─── Border Colors ─────────────────────────────────────────────────────────
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderLight = Color(0xFFDFE4E6);

  // ─── Text Colors ───────────────────────────────────────────────────────────
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color textGrey1 = Color(0xFF595C5D);
  static const Color textLight = Color(0xFFC7C7C7);
  static const Color textSecondary = Color(0xFF4A6B7E);
  static const Color textMuted = Color(0xFF6E7FA6);
  static const Color textLink = Color(0xFF4A90D9);
  static const Color greyLight = Color(0xFFB0B0B0);

  static const Color red = Color(0xFFFF3B30);

  // ─── Gradient Colors ───────────────────────────────────────────────────────
  static const Color greenGradientStart = Color(0xFF1B8A3E);
  static const Color greenGradientEnd = Color(0xFF145F2C);

  // ─── Other Colors ───────────────────────────────────────────────────────────
  static const Color guestText = Color(0xFF006B2B);
  static const Color success = Color(0xFF03B477);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color infoLight = Color(0xFFE8F4FB);
  static const Color alertYellow = Color(0xFFFFF3CD);
  static const Color starYellow = Color(0xFFFFF8E1);

  // ─── Icon Colors ───────────────────────────────────────────────────────────
  static const Color iconBackground = Color(0xFFCAD6FF);
  static const Color iconWhite = Color(0xFFFFFFFF);
  static const Color iconHand = Color(0xFFFFFFFF);
  static const Color iconMedical = Color(0xFFFFFFFF);
  static const Color iconChevron = Color(0xFFC7D6FB);

  // ─── I Need Support Button Colors ─────────────────────────────────────────
  static const Color iNeedSupportBg = Color(0xFFFF9800);
  static const Color iNeedSupportText = Color(0xFFFFFFFF);
  static const Color iNeedSupportIconBg = Color(0x33FFFFFF);
  static const Color iNeedSupportIcon = Color(0xFFFFFFFF);

  // ─── Therapist Button Colors ────────────────────────────────────────────────
  static const Color therapistBg = Color(0xFF30C45D);
  static const Color therapistText = Color(0xFFFFFFFF);
  static const Color therapistIconBg = Color(0x1AFFFFFF);
  static const Color therapistIcon = Color(0xFFECF3FF);

  // ─── Menu & Card Colors ───────────────────────────────────────────────────
  static const Color menuIconBg = Color(0xFFBFCDF3);
  static const Color cardGrey = Color(0xFFEFF3F2);

  // ─── Gradient ─────────────────────────────────────────────────────────────
  static const RadialGradient blueGreenGradient = RadialGradient(
    colors: [Color(0xFF4FC3F7), Color(0xFF1B8A3E)],
  );

  // ─── Special ─────────────────────────────────────────────────────────────
  static const Color relaxPurple = Color(0xFFF8F0FF);
  static const Color successGreen = Color(0xFF38C968);
  static const Color lightBlue = Color(0xFFF0F8FF);
  static const Color lightGreen = Color(0xFFF5FFF9);

  // ─── Gradient ────────────────────────────────────────────────────────────
  static const LinearGradient purpleBlueGradient = LinearGradient(
    colors: [Color(0xFF7B61FF), Color(0xFF4A90D9)],
  );

  // ─── Vertical Background Gradient ──────────────────────────────────────
  static const LinearGradient verticalBackgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [gradientTop, gradientMiddle, gradientBottom],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient sverticalBackgroundGradient = verticalBackgroundGradient;
}

typedef AppColor = AppColors;
