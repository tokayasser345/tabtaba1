import 'package:flutter/material.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

// SCREEN 9: Earnings
class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  static const List<String> _rangeLabels = [
    'Last 6 Months',
    'Last 3 Months',
    'Last Year',
  ];
  int _selectedRangeIndex = 0;

  String get _selectedRangeLabel => _rangeLabels[_selectedRangeIndex];

  @override
  Widget build(BuildContext context) {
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
                      const Text(
                        'Earnings',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const Text(
                        'Welcome back, here is your financial summary for this month.',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Total earnings card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              AppColors.greenGradientStart,
                              AppColors.greenGradientEnd,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total Available Earnings',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                ),
                                const Icon(
                                  Icons.account_balance_wallet_outlined,
                                  color: Colors.white70,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text.rich(
                              TextSpan(
                                text: '12,450',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                ),
                                children: [
                                  TextSpan(
                                    text: ' EGP',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Center(
                                child: Text(
                                  'Withdraw Earnings',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: _EarningMiniCard(
                              icon: Icons.more_horiz,
                              label: 'Pending',
                              value: '1,200 SAR',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _EarningMiniCard(
                              icon: Icons.trending_up,
                              label: 'Monthly Growth',
                              value: '+15%',
                              isGreen: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // ✅ Chart - محسّن بشكل كامل
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Earnings\nAnalysis',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    color: Color(0xFF064E3B), // أخضر غامق زي الصورة
                                  ),
                                ),
                                // ✅ Dropdown محسّن
                                PopupMenuButton<int>(
                                  offset: const Offset(0, 40), // بيخلي القائمة تظهر تحت الزر مباشرة
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 8,
                                  onSelected: (value) {
                                    setState(() => _selectedRangeIndex = value);
                                  },
                                  itemBuilder: (context) => [
                                    for (int i = 0; i < _rangeLabels.length; i++)
                                      PopupMenuItem<int>(
                                        value: i,
                                        child: Text(
                                          _rangeLabels[i],
                                          style: TextStyle(
                                            color: i == _selectedRangeIndex ? AppColors.primary : Colors.black87,
                                            fontWeight: i == _selectedRangeIndex ? FontWeight.bold : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                  ],
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F5F9),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          _selectedRangeLabel,
                                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(Icons.keyboard_arrow_down, size: 18),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                return SizedBox(
                                  height: 100,
                                  width: constraints.maxWidth, // ✅ يضمن إن الـ Chart ياخد العرض الكامل
                                  child: CustomPaint(
                                    painter: _LineChartPainter(rangeIndex: _selectedRangeIndex),
                                    size: Size(constraints.maxWidth, 100), // ✅ يحدد الحجم صراحةً
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: _getMonthLabels(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Recent Transactions
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Recent Transactions',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            'View All',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _TransactionCard(
                        icon: Icons.videocam_outlined,
                        title: 'Consultation Session',
                        date: '12 June 2024',
                        amount: '+250 EGP',
                        status: 'Completed',
                        isPositive: true,
                      ),
                      const SizedBox(height: 10),
                      _TransactionCard(
                        icon: Icons.account_balance_wallet_outlined,
                        title: 'Earnings Withdrawal',
                        date: '08 June 2024',
                        amount: '-5,000 EGP',
                        status: 'Processing',
                        isPositive: false,
                      ),
                    ],
                  ),
                ),
              ),
              if (!widget.hideBottomNav) buildBottomNav(context, 3),
            ],
          ),
        ),
      ),
    );
  }



  // ✅ الحصول على أسماء الأشهر حسب الفترة المختارة
  List<Widget> _getMonthLabels() {
    List<String> labels;
    switch (_selectedRangeIndex) {
      case 0: // Last 6 Months
        labels = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
        break;
      case 1: // Last 3 Months
        labels = ['Apr', 'May', 'Jun'];
        break;
      case 2: // Last Year
        labels = [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec'
        ];
        break;
      default:
        labels = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
    }
    return labels
        .map((label) => Text(
      label,
      style: const TextStyle(color: AppColors.textGrey, fontSize: 11),
    ))
        .toList();
  }
}

class _EarningMiniCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isGreen;

  const _EarningMiniCard({
    required this.icon,
    required this.label,
    required this.value,
    this.isGreen = false,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 18),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: isGreen ? AppColors.primary : AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;
  final String amount;
  final String status;
  final bool isPositive;

  const _TransactionCard({
    required this.icon,
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  date,
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isPositive ? AppColors.primary : AppColors.red,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositive
                      ? AppColors.primaryLight
                      : AppColors.alertYellow,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    color: isPositive ? AppColors.primary : AppColors.orange,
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

// ✅ Line Chart Painter محسّن - منحنٍ مع نقاط
class _LineChartPainter extends CustomPainter {
  final int rangeIndex;

  _LineChartPainter({required this.rangeIndex});

  @override
  void paint(Canvas canvas, Size size) {
    // رسم خط خفيف في الخلفية (Grid line)
    final gridPaint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.1)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 1; i < 4; i++) {
      double y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // نقاط البيانات حسب الفترة المختارة
    List<Offset> points;
    switch (rangeIndex) {
      case 0: // Last 6 Months
        points = [
          Offset(0, size.height * 0.75),
          Offset(size.width * 0.17, size.height * 0.6),
          Offset(size.width * 0.33, size.height * 0.55),
          Offset(size.width * 0.5, size.height * 0.58),
          Offset(size.width * 0.67, size.height * 0.4),
          Offset(size.width * 0.83, size.height * 0.25),
          Offset(size.width, size.height * 0.3),
        ];
        break;
      case 1: // Last 3 Months
        points = [
          Offset(0, size.height * 0.6),
          Offset(size.width * 0.33, size.height * 0.4),
          Offset(size.width * 0.67, size.height * 0.25),
          Offset(size.width, size.height * 0.3),
        ];
        break;
      case 2: // Last Year
        points = [
          Offset(0, size.height * 0.8),
          Offset(size.width * 0.09, size.height * 0.75),
          Offset(size.width * 0.18, size.height * 0.7),
          Offset(size.width * 0.27, size.height * 0.65),
          Offset(size.width * 0.36, size.height * 0.6),
          Offset(size.width * 0.45, size.height * 0.55),
          Offset(size.width * 0.55, size.height * 0.5),
          Offset(size.width * 0.64, size.height * 0.45),
          Offset(size.width * 0.73, size.height * 0.35),
          Offset(size.width * 0.82, size.height * 0.3),
          Offset(size.width * 0.91, size.height * 0.25),
          Offset(size.width, size.height * 0.28),
        ];
        break;
      default:
        points = [
          Offset(0, size.height * 0.75),
          Offset(size.width * 0.17, size.height * 0.6),
          Offset(size.width * 0.33, size.height * 0.55),
          Offset(size.width * 0.5, size.height * 0.58),
          Offset(size.width * 0.67, size.height * 0.4),
          Offset(size.width * 0.83, size.height * 0.25),
          Offset(size.width, size.height * 0.3),
        ];
    }

    // رسم الخط المنحني (Curved Line)
    final path = Path();
    path.moveTo(points[0].dx, points[0].dy);

    for (int i = 0; i < points.length - 1; i++) {
      final p0 = i > 0 ? points[i - 1] : points[i];
      final p1 = points[i];
      final p2 = points[i + 1];
      final p3 = i + 2 < points.length ? points[i + 2] : p2;

      final cp1x = p1.dx + (p2.dx - p0.dx) / 6;
      final cp1y = p1.dy + (p2.dy - p0.dy) / 6;
      final cp2x = p2.dx - (p3.dx - p1.dx) / 6;
      final cp2y = p2.dy - (p3.dy - p1.dy) / 6;

      path.cubicTo(cp1x, cp1y, cp2x, cp2y, p2.dx, p2.dy);
    }

    final linePaint = Paint()
      ..color = const Color(0xFF059669) // أخضر زي الصورة
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, linePaint);

    // رسم النقاط على الخط
    final dotPaint = Paint()..color = const Color(0xFF059669);
    for (var point in points) {
      canvas.drawCircle(point, 4, dotPaint);
      // دائرة بيضاء داخل النقطة
      canvas.drawCircle(
        point,
        2,
        Paint()..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}