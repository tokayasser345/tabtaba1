import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/theme/app_colors.dart';

class ProfileDetailsHeader extends StatelessWidget {
  const ProfileDetailsHeader({
    super.key,
    required this.onBack,
    required this.onSave,
  });

  final VoidCallback onBack;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: Icon(Icons.arrow_back, color: AppColors.primary, size: 22.sp),
          ),
          Text(
            'Edit profile',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const Spacer(),
          TextButton(onPressed: onSave, child: const Text('Save')),
        ],
      ),
    );
  }
}
