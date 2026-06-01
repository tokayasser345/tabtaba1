import 'package:flutter/material.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class SessionDetailScreen extends StatelessWidget {
  final String title;
  final String duration;
  final IconData icon;

  const SessionDetailScreen({
    super.key,
    required this.title,
    required this.duration,
    required this.icon,
  });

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
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(color: AppColors.textDark.withValues(alpha: 0.05), blurRadius: 10),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_ios_new, color: AppColors.primary, size: 20),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text('Session', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(color: AppColors.textDark.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 10)),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(color: AppColors.infoLight, borderRadius: BorderRadius.circular(16)),
                                  child: Icon(icon, color: AppColors.blue, size: 40),
                                ),
                                IconButton(icon: Icon(Icons.more_horiz, color: AppColors.textGrey), onPressed: () {}),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(color: AppColors.successLight, borderRadius: BorderRadius.circular(20)),
                              child: Text(duration, style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w600, fontSize: 14)),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'This session will help you relax and find inner peace through guided exercises.',
                              style: TextStyle(fontSize: 15, color: Color(0xFF414753), height: 1.5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Center(
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color(0xFF27619A),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: const Color(0xFF27619A).withValues(alpha: 0.4), blurRadius: 20, offset: const Offset(0, 8)),
                            ],
                          ),
                          child: Icon(Icons.play_arrow, color: AppColors.white, size: 40),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text('Tap to start', style: TextStyle(fontSize: 16, color: AppColors.textGrey)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}