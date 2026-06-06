import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

/// Branded skeleton loader using Tabtaba primary green tones.
class BrandedShimmer extends StatelessWidget {
  const BrandedShimmer({super.key, required this.child});

  final Widget child;

  static Color get baseColor => AppColors.primary.withValues(alpha: 0.1);
  static Color get highlightColor => AppColors.primary.withValues(alpha: 0.3);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: child,
    );
  }
}
