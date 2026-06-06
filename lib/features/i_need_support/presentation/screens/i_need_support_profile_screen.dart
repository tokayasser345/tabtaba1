import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/i_need_support/data/services/patient_service.dart';
import 'package:tabtaba/features/patient/data/models/patient_profile_response.dart';
import 'i_need_support_subscription_plans_screen.dart';
import 'i_need_support_profile_details_screen.dart';
import 'i_need_support_privacy_policy_screen.dart';
import 'i_need_support_settings_screen.dart';
import 'i_need_support_help_support_screen.dart';

class PatientProfileScreen extends StatefulWidget {
  const PatientProfileScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  State<PatientProfileScreen> createState() => _PatientProfileScreenState();
}

class _PatientProfileScreenState extends State<PatientProfileScreen> {
  final PatientService _patientService = PatientService();
  bool _isLoading = true;
  PatientProfileResponse? _profile;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    setState(() => _isLoading = true);
    final result = await _patientService.getProfileDetails();
    if (mounted) {
      setState(() {
        if (result['success'] == true && result['data'] is PatientProfileResponse) {
          _profile = result['data'] as PatientProfileResponse;
        }
        _isLoading = false;
      });
    }
  }

  Widget _buildProfileImage() {
    final url = _profile?.profileImageUrl;
    if (url != null && url.startsWith('http')) {
      return Image.network(
        url,
        width: 104.w,
        height: 104.w,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _fallbackAvatar(),
      );
    }
    return _fallbackAvatar();
  }

  Widget _fallbackAvatar() => CircleAvatar(
        radius: 52.r,
        backgroundColor: AppColors.menuIconBg,
        child: Icon(
          Icons.person,
          size: 60.w,
          color: AppColors.primary,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreenWrapper(
      bottomNavigationBar: widget.hideBottomNav
          ? null
          : buildBottomNav(
              context,
              6,
              isTherapist: false,
            ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Column(
              children: [
                const _TopBar(),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 28.h),
                  child: ClipOval(
                    child: _buildProfileImage(),
                  ),
                ),
                Text(
                  _profile?.fullName.isNotEmpty == true
                      ? _profile!.fullName
                      : 'User Name',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  _profile?.email.isNotEmpty == true
                      ? _profile!.email
                      : 'user@example.com',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textGrey,
                  ),
                ),
                SizedBox(height: 24.h),
                Column(
                  children: [
                    SizedBox(height: 16.h),
                    _MenuItem(
                      icon: Icons.person_outline_rounded,
                      iconBgColor: AppColors.menuIconBg,
                      iconColor: AppColors.primary,
                      label: 'Profile',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfileDetailsScreen(),
                        ),
                      ),
                    ),
                    _MenuItem(
                      icon: Icons.account_balance_wallet_outlined,
                      iconBgColor: AppColors.menuIconBg,
                      iconColor: AppColors.primary,
                      label: 'Payment Method',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SubscriptionPlansScreen(),
                        ),
                      ),
                    ),
                    _MenuItem(
                      icon: Icons.lock_outline,
                      iconBgColor: AppColors.menuIconBg,
                      iconColor: AppColors.primary,
                      label: 'Privacy Policy',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PrivacyPolicyScreen(),
                        ),
                      ),
                    ),
                    _MenuItem(
                      icon: Icons.settings_outlined,
                      iconBgColor: AppColors.menuIconBg,
                      iconColor: AppColors.primary,
                      label: 'Settings',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SettingsScreen()),
                      ),
                    ),
                    _MenuItem(
                      icon: Icons.help_outline,
                      iconBgColor: AppColors.menuIconBg,
                      iconColor: AppColors.primary,
                      label: 'Help',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HelpSupportScreen(),
                        ),
                      ),
                    ),
                    _MenuItem(
                      icon: Icons.logout_outlined,
                      iconBgColor: AppColors.menuIconBg,
                      iconColor: AppColors.primary,
                      label: 'Logout',
                      isLast: true,
                      onTap: () => _showLogoutDialog(context),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String label;
  final bool isLast;
  final VoidCallback? onTap;

  const _MenuItem({
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.label,
    this.isLast = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 10.h),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.transparent)),
        ),
        child: Row(
          children: [
            Container(
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                color: iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 20.w),
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textDark,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.iconChevron, size: 24.w),
          ],
        ),
      ),
    );
  }
}

void _showLogoutDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(
          'Log Out',
          style: TextStyle(fontSize: 21.sp, fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: AppColors.textMuted, fontSize: 16.sp),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: AppColors.success,
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const RoleSelectionScreen(),
                ),
                    (route) => false,
              );
            },
            child: Text(
              'Ok',
              style: TextStyle(
                color: AppColors.success,
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      );
    },
  );
}
