import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/routes/app_routes.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(32.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  AppAssets.logo,
                  height: 300.h,
                  width: 300.w,
                  filterQuality: FilterQuality.high,
                  isAntiAlias: true,
                ),
                SizedBox(height: 40.h),
                GestureDetector(
                  onTap: () => Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.createAccount,
                  ),
                  child: Container(
                    width: double.infinity,
                    height: 80.h,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                      color: AppColors.iNeedSupportBg,
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48.w,
                          height: 48.w,
                          decoration: const BoxDecoration(
                            color: AppColors.iNeedSupportIconBg,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              AppAssets.handIcon,
                              color: AppColors.iNeedSupportIcon,
                              width: 25.w,
                              height: 28.h,
                              filterQuality: FilterQuality.high,
                              isAntiAlias: true,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Text(
                          'I Need Support',
                          style: GoogleFonts.poppins(
                            color: AppColors.iNeedSupportText,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.arrow_forward,
                          color: AppColors.iNeedSupportText,
                          size: 20.w,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.therapistRegistrationWelcome,
                  ),
                  child: Container(
                    width: double.infinity,
                    height: 80.h,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                      color: AppColors.therapistBg,
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48.w,
                          height: 48.w,
                          decoration: const BoxDecoration(
                            color: AppColors.therapistIconBg,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              AppAssets.medicalIcon,
                              color: AppColors.therapistIcon,
                              width: 25.w,
                              height: 25.h,
                              filterQuality: FilterQuality.high,
                              isAntiAlias: true,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Text(
                          'Therapist',
                          style: GoogleFonts.poppins(
                            color: AppColors.therapistText,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.arrow_forward,
                          color: AppColors.therapistText,
                          size: 20.w,
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.login);
                      },
                      child: Text.rich(
                        TextSpan(
                          text: 'Already have an account? ',
                          style: GoogleFonts.poppins(
                            color: AppColors.textGrey,
                            fontSize: 14.sp,
                          ),
                          children: [
                            TextSpan(
                              text: 'Log in',
                              style: GoogleFonts.poppins(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.patientTabs,
                        );
                      },
                      child: Text(
                        'Continue as Guest',
                        style: GoogleFonts.poppins(
                          color: AppColors.guestText,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
