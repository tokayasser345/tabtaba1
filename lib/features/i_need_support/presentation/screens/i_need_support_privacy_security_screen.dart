import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/responsive_screen_wrapper.dart';
import 'package:tabtaba/features/shared/data/services/settings_service.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  final SettingsService _settingsService = SettingsService();
  bool _profilePrivate = false;
  bool _shareData = true;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final result = await _settingsService.getSettings();
    if (mounted && result['success']) {
      setState(() {
        _profilePrivate = result['data']['isPrivate'] ?? false;
        _shareData = result['data']['allowDataSharing'] ?? true;
        _isLoading = false;
      });
    } else if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updatePrivacy(String key, bool value) async {
    final result = await _settingsService.updatePrivacySettings({key: value});
    if (mounted && !result['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to update settings')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreenWrapper(
      showAIButton: true,
      showBackButton: true,
      title: 'Privacy & Security',
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Account Privacy', style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
            SizedBox(height: 16.h),
            _buildToggleItem(
              'Private Profile', 
              'Only your therapist can see your full details.', 
              _profilePrivate,
              (val) {
                setState(() => _profilePrivate = val);
                _updatePrivacy('isPrivate', val);
              }
            ),
            _buildToggleItem(
              'Data Sharing', 
              'Help us improve by sharing anonymous usage data.', 
              _shareData,
              (val) {
                setState(() => _shareData = val);
                _updatePrivacy('allowDataSharing', val);
              }
            ),
            SizedBox(height: 30.h),
            _buildSection('Data security', 'We use industry-standard security measures to protect your account and personal information from unauthorized access.'),
            _buildSection('Account safety', 'Keep your password private\nUse a strong password\nSign out from shared devices'),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                Text(subtitle, style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey)),
              ],
            ),
          ),
          Switch(
            value: value, 
            onChanged: onChanged,
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
        SizedBox(height: 8.h),
        Text(content, style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5)),
        SizedBox(height: 20.h),
      ],
    );
  }
}
