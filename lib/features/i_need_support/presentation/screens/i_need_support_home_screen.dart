import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/knowledge/presentation/screens/knowledge_library_screen.dart';

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({
    super.key,
    this.hideBottomNav = false,
    this.onOpenRelaxTab,
  });

  final bool hideBottomNav;
  final VoidCallback? onOpenRelaxTab;

  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
  int selectedMood = 2; // Neutral is default

  Map<String, dynamic>? _dashboardData;

  final List<String> moods = const ['DEPRESSED', 'SAD', 'NEUTRAL', 'HAPPY'];
  final List<IconData> moodIcons = const [
    Icons.sentiment_very_dissatisfied,
    Icons.sentiment_dissatisfied,
    Icons.sentiment_neutral,
    Icons.sentiment_satisfied,
  ];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    await Future.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;

    setState(() {
      _dashboardData = {
        'StreakDays': 12,
        'MeditationMins': 340,
        'MeditationIncreaseRate': '+15% this week',
        'MoodAverage': 4.8,
        'TotalMoodEntries': 28,
        'TopActivity': 'Deep Breathing',
        'ActivitiesDone': 42,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.verticalBackgroundGradient,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _fetchData,
            color: AppColors.primary,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: _buildDashboardContent(),
            ),
          ),
        ),
        bottomNavigationBar: widget.hideBottomNav
            ? null
            : buildBottomNav(context, 0, isTherapist: false),

        // ✅ الأيقونة بتاعت الشات بوت موجودة هنا زي ما هي بالظبط
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Chatbot integration
          },
          backgroundColor: AppColors.primary,
          child: const Icon(Icons.support_agent, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildDashboardContent() {
    final dash = _dashboardData;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Row
        Row(
          children: [
            _buildProfileImage(),
            const Spacer(),
            _buildLogo(),
            const Spacer(),
            _buildNotificationIcon(),
          ],
        ),
        SizedBox(height: 24.h),

        // Mood Vibe Section
        Text(
          'mood Vibe',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: 14.h),
        _buildMoodSelector(),
        SizedBox(height: 24.h),

        // Stats Grid (2x2 Layout matching the image)
        if (dash != null) ...[_buildStatsGrid(dash), SizedBox(height: 24.h)],

        // Full Width Library Button
        _buildLibraryButton(),
        SizedBox(height: 8.h),
      ],
    );
  }

  // New Grid Layout for Stats to match the image design
  Widget _buildStatsGrid(Map<String, dynamic> dash) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.h,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.4,
      children: [
        // Card 1: Daily Streak (Green)
        _buildStatCard(
          title: 'DAILY STREAK',
          value: '${dash['StreakDays'] ?? 0}',
          unit: 'days',
          progress: ((dash['StreakDays'] ?? 0) / 30).clamp(0.0, 1.0),
          bgColor: AppColors.primary,
          textColor: Colors.white,
          subtitleColor: Colors.white70,
        ),
        // Card 2: Meditation (Light Grey)
        _buildStatCard(
          title: 'MEDITATION',
          value: '${dash['MeditationMins'] ?? 0}',
          unit: 'min',
          subtitle: dash['MeditationIncreaseRate'],
          subtitleIcon: Icons.trending_up,
          bgColor: const Color(0xFFF0F2F5),
          textColor: AppColors.textDark,
          subtitleColor: AppColors.primary,
        ),
        // Card 3: Avg Mood (Light Purple/Grey)
        _buildStatCard(
          title: 'AVG MOOD',
          value: '${(dash['MoodAverage'] ?? 0.0).toStringAsFixed(1)}',
          icon: '😊',
          subtitle: 'Based on ${dash['TotalMoodEntries']} entries',
          bgColor: const Color(0xFFEAEAF2),
          textColor: const Color(0xFFFFB800),
          subtitleColor: AppColors.textGrey,
          isLargeValue: true,
        ),
        // Card 4: Activities (Blue)
        _buildStatCard(
          title: 'ACTIVITIES',
          value: '${dash['ActivitiesDone'] ?? 0}',
          unit: 'done',
          subtitle: 'Top: ${dash['TopActivity']}',
          bgColor: const Color(0xFF4A90E2),
          textColor: Colors.white,
          subtitleColor: Colors.white70,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    String? unit,
    String? icon,
    String? subtitle,
    IconData? subtitleIcon,
    double? progress,
    required Color bgColor,
    required Color textColor,
    Color? subtitleColor,
    bool isLargeValue = false,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: subtitleColor ?? textColor.withValues(alpha: 0.7),
              fontSize: 9.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (icon != null) Text(icon, style: TextStyle(fontSize: 20.sp)),
              Text(
                value,
                style: TextStyle(
                  color: textColor,
                  fontSize: isLargeValue ? 32.sp : 28.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (unit != null)
                Padding(
                  padding: EdgeInsets.only(bottom: 6.h, left: 4.w),
                  child: Text(
                    unit,
                    style: TextStyle(
                      color: textColor.withValues(alpha: 0.8),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          if (progress != null)
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white24,
              color: Colors.white,
              minHeight: 4.h,
              borderRadius: BorderRadius.circular(2.r),
            )
          else if (subtitle != null)
            Row(
              children: [
                if (subtitleIcon != null)
                  Icon(subtitleIcon, size: 14.sp, color: subtitleColor),
                SizedBox(width: 4.w),
                Expanded(
                  child: Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildMoodSelector() {
    final translatedMoods = ['Depressed', 'Sad', 'Neutral', 'Happy'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(moods.length, (i) {
        final selected = i == selectedMood;
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedMood = i;
            });
          },
          child: Column(
            children: [
              Container(
                width: 56.w,
                height: 56.w,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : AppColors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 5.r,
                    ),
                  ],
                ),
                child: Icon(
                  moodIcons[i],
                  color: selected ? AppColors.white : AppColors.greyLight,
                  size: 26.w,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                translatedMoods[i],
                style: TextStyle(
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.primary : AppColors.textGrey,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildProfileImage() => CircleAvatar(
    radius: 25.r,
    backgroundColor: AppColors.primaryLight,
    // backgroundImage: NetworkImage('https://via.placeholder.com/150'),
    child: Icon(Icons.person, color: AppColors.primary),
  );

  Widget _buildLogo() => Image.asset(AppAssets.logo, width: 142.w);

  Widget _buildNotificationIcon() =>
      Icon(Icons.notifications_outlined, color: AppColors.textDark, size: 24.w);

  Widget _buildLibraryButton() => SizedBox(
    width: double.infinity,
    height: 50.h,
    child: ElevatedButton(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const KnowledgeLibraryScreen()),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.r),
        ),
        elevation: 0,
      ),
      child: Text(
        'Go to the library',
        style: TextStyle(
          color: Colors.white,
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
