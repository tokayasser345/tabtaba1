import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

// SCREEN 10: Therapist Profile
// ═══════════════════════════════════════════════════════════════════════════
class TherapistProfileScreen extends StatelessWidget {
  const TherapistProfileScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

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
                  child: Column(
                    children: [
                      // Header
                      Container(
                        color: Colors.white,
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                ClipOval(
                                  child: Image.asset(
                                    AppAssets.doctorProfile,
                                    width: 100.w,
                                    height: 100.w,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        CircleAvatar(
                                      radius: 50.r,
                                      backgroundColor: AppColors.primaryLight,
                                      child: Icon(Icons.person,
                                          size: 60.w, color: AppColors.primary),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(4.w),
                                    decoration: const BoxDecoration(
                                        color: AppColors.primary,
                                        shape: BoxShape.circle),
                                    child: Icon(Icons.verified,
                                        color: Colors.white, size: 16.w),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Text('Dr. rawan Rashed',
                                style: TextStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary)),
                            Text('Clinical Psychologist • 8 Years Experience',
                                style: TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 13.sp)),
                            SizedBox(height: 12.h),
                            Wrap(
                              spacing: 8.w,
                              runSpacing: 8.h,
                              children: [
                                'Anxiety & Stress',
                                'Family Relations',
                                'Depression'
                              ].map((tag) {
                                return Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.w, vertical: 6.h),
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: AppColors.primary),
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Text(tag,
                                      style: TextStyle(
                                          color: AppColors.primary,
                                          fontSize: 12.sp)),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Stats
                            Row(
                              children: [
                                _ProfileStatCard(
                                    label: "Today's Sessions", value: '5'),
                                SizedBox(width: 12.w),
                                _ProfileStatCard(
                                    label: 'Total Patients', value: '142'),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Row(
                              children: [
                                _ProfileStatCard(
                                    label: 'Earnings (Month)', value: '12,400'),
                                SizedBox(width: 12.w),
                                _ProfileStatCard(
                                    label: 'Work Hours', value: '32'),
                              ],
                            ),
                            SizedBox(height: 20.h),

                            // Qualifications
                            _SectionCard(
                              icon: Icons.school_outlined,
                              title: 'Qualifications & Certificates',
                              children: [
                                _QualItem(
                                    icon: Icons.school,
                                    title: 'M.Sc. in Clinical Psychology',
                                    sub: 'Cairo University • 2016'),
                                const Divider(),
                                _QualItem(
                                    icon: Icons.shield_outlined,
                                    title: 'Health Specialties Authority License',
                                    sub: 'License No: 15-A-0034'),
                              ],
                            ),
                            SizedBox(height: 16.h),

                            // Session pricing
                            _SectionCard(
                              icon: Icons.account_balance_wallet_outlined,
                              title: 'Session Pricing',
                              children: [
                                _PriceRow(
                                    label: '45 Minute Session', price: '200 EGP'),
                                const Divider(),
                                _PriceRow(
                                    label: 'Quick Consultation (15 min)',
                                    price: '100 EGP'),
                              ],
                            ),
                            SizedBox(height: 16.h),

                            // Working Hours
                            _SectionCard(
                              icon: Icons.access_time,
                              title: 'Working Hours',
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Sunday –\nThursday',
                                        style: TextStyle(
                                            color: AppColors.textGrey,
                                            fontSize: 13.sp)),
                                    Text('09:00 AM - 05:00\nPM',
                                        style: TextStyle(fontSize: 13.sp),
                                        textAlign: TextAlign.right),
                                  ],
                                ),
                                const Divider(),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Saturday',
                                        style: TextStyle(
                                            color: AppColors.textGrey,
                                            fontSize: 13.sp)),
                                    Text('10:00 AM - 02:00 PM',
                                        style: TextStyle(fontSize: 13.sp)),
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                Center(
                                    child: Text('Edit Weekly Schedule',
                                        style: TextStyle(
                                            color: AppColors.primary,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13.sp))),
                              ],
                            ),
                            SizedBox(height: 16.h),

                            // Settings items
                            _SettingsTile(
                                icon: Icons.person_outline,
                                label: 'Personal Information'),
                            _SettingsTile(
                                icon: Icons.shield_outlined,
                                label: 'Security & Password'),
                            _SettingsTile(
                                icon: Icons.language,
                                label: 'Language',
                                trailing: 'English'),
                            SizedBox(height: 8.h),
                            GestureDetector(
                              onTap: () => _showLogoutDialog(context),
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                child: Row(
                                  children: [
                                    Icon(Icons.logout,
                                        color: AppColors.red, size: 24.w),
                                    SizedBox(width: 12.w),
                                    Text('Logout',
                                        style: TextStyle(
                                            color: AppColors.red,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16.sp)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (!hideBottomNav) buildBottomNav(context, 4),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  final String label;
  final String value;
  const _ProfileStatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(16.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: TextStyle(color: AppColors.textGrey, fontSize: 12.sp)),
            SizedBox(height: 4.h),
            Text(value,
                style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;
  const _SectionCard(
      {required this.icon, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16.r)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 20.w),
              SizedBox(width: 8.w),
              Text(title,
                  style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
            ],
          ),
          SizedBox(height: 12.h),
          ...children,
        ],
      ),
    );
  }
}

class _QualItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  const _QualItem({required this.icon, required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(10.r)),
          child: Icon(icon, color: AppColors.primary, size: 18.w),
        ),
        SizedBox(width: 12.w),
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp)),
            Text(sub,
                style: TextStyle(color: AppColors.textGrey, fontSize: 12.sp)),
          ],
        )),
        Icon(Icons.chevron_right, color: AppColors.textGrey, size: 24.w),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String price;
  const _PriceRow({required this.label, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: TextStyle(color: AppColors.textGrey, fontSize: 13.sp)),
            Text(price,
                style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp)),
          ],
        ),
        Text('Edit',
            style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 14.sp)),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? trailing;
  const _SettingsTile({required this.icon, required this.label, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(14.r)),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textGrey, size: 20.w),
          SizedBox(width: 12.w),
          Expanded(child: Text(label, style: TextStyle(fontSize: 15.sp))),
          if (trailing != null)
            Text(trailing!,
                style: TextStyle(color: AppColors.textGrey, fontSize: 13.sp)),
          SizedBox(width: 4.w),
          Icon(Icons.chevron_right, color: AppColors.textGrey, size: 24.w),
        ],
      ),
    );
  }
}

void _showLogoutDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Log Out',
            style: TextStyle(fontSize: 21.sp, fontWeight: FontWeight.w700)),
        content: Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: AppColors.textMuted, fontSize: 16.sp),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: TextStyle(
                    color: AppColors.success,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute<void>(
                    builder: (_) => const RoleSelectionScreen()),
                (route) => false,
              );
            },
            child: Text('Ok',
                style: TextStyle(
                    color: AppColors.success,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp)),
          ),
        ],
      );
    },
  );
}
