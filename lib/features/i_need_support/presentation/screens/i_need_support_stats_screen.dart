import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/shared/presentation/widgets/app_bottom_nav_bar.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: SafeArea(
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.verticalBackgroundGradient,
              ),
              child: Column(
                children: [
                  // Logo Section
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        ClipOval(
                          child: Image.asset(
                            'assets/logo/logo.png',
                            height: 142.h,
                            width: 142.h,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,
                            isAntiAlias: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          _buildLineChartCard(),
                          const SizedBox(height: 20),
                          _buildBarChartCard(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox.shrink(),
                ],
              ),
            ),
          ),
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: 5,
            hide: hideBottomNav,
            isTherapist: false,
          ),
        ),
        Positioned(right: 16, bottom: 100, child: buildAIChatButton(context)),
      ],
    );
  }

  Widget _buildLineChartCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mood Tracking',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '72% Positive Vibes',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF4A7C2E).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.sentiment_satisfied_alt,
                  color: Color(0xFF4A7C2E),
                  size: 28,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 120,
            child: CustomPaint(
              size: const Size(double.infinity, 120),
              painter: MoodLineChartPainter(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDayLabel('MON'),
              _buildDayLabel('TUE'),
              _buildDayLabel('WED'),
              _buildDayLabel('THU'),
              _buildDayLabel('FRI'),
              _buildDayLabel('SAT'),
              _buildDayLabel('SUN'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBarChartCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mood Tracking',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'THIS WEEK',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF9800),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 140,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBarChartItem(0.4, const Color(0xFFFFB74D), 'M'),
                _buildBarChartItem(0.7, const Color(0xFF4CAF50), 'T'),
                _buildBarChartItem(0.5, const Color(0xFFFFEB3B), 'W'),
                _buildBarChartItem(0.9, const Color(0xFF66BB6A), 'T'),
                _buildBarChartItem(0.3, const Color(0xFFBA68C8), 'F'),
                _buildBarChartItem(0.2, const Color(0xFFFFA726), 'S'),
                _buildBarChartItem(0.6, const Color(0xFF42A5F5), 'S'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayLabel(String day) {
    return Text(
      day,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: Colors.grey[500],
      ),
    );
  }

  Widget _buildBarChartItem(double heightRatio, Color color, String day) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 12,
          height: 100 * heightRatio,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [color, color.withValues(alpha: 0.6)],
            ),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

class MoodLineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4A7C2E)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();

    final samplePoints = <Offset>[
      Offset(size.width * 0.08, size.height * 0.70),
      Offset(size.width * 0.28, size.height * 0.52),
      Offset(size.width * 0.46, size.height * 0.60),
      Offset(size.width * 0.66, size.height * 0.36),
      Offset(size.width * 0.84, size.height * 0.48),
      Offset(size.width * 0.97, size.height * 0.55),
    ];

    path.moveTo(samplePoints.first.dx, samplePoints.first.dy);

    for (int i = 0; i < samplePoints.length - 1; i++) {
      final p0 = samplePoints[i - 1 < 0 ? 0 : i - 1];
      final p1 = samplePoints[i];
      final p2 = samplePoints[i + 1];
      final p3 =
          samplePoints[i + 2 > samplePoints.length - 1
              ? samplePoints.length - 1
              : i + 2];

      final cp1 = Offset(
        p1.dx + (p2.dx - p0.dx) / 6,
        p1.dy + (p2.dy - p0.dy) / 6,
      );
      final cp2 = Offset(
        p2.dx - (p3.dx - p1.dx) / 6,
        p2.dy - (p3.dy - p1.dy) / 6,
      );

      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p2.dx, p2.dy);
    }

    final glowPaint = Paint()
      ..color = const Color(0xFF4A7C2E).withValues(alpha: 0.18)
      ..strokeWidth = paint.strokeWidth + 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, paint);

    final pointsPaint = Paint()..color = const Color(0xFF4A7C2E);
    for (final point in samplePoints) {
      canvas.drawCircle(point, 7, pointsPaint);
      canvas.drawCircle(point, 3.3, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
