import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

class TherapistRegistrationDocumentsScreen extends StatefulWidget {
  const TherapistRegistrationDocumentsScreen({super.key});

  @override
  State<TherapistRegistrationDocumentsScreen> createState() => _TherapistRegistrationDocumentsScreenState();
}

class _TherapistRegistrationDocumentsScreenState extends State<TherapistRegistrationDocumentsScreen> {
  String? cvFileName;
  List<String> certFileNames = [];

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const TabtabaLogoRegistration(large: true),
                  SizedBox(height: 24.h),
                  Text(
                    'Start your journey as a therapist',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.successGreen,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Create your account to help others and grow your professional impact.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textGrey,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Step Indicator
              Row(
                children: [
                  const Icon(Icons.verified_user_outlined, color: AppColors.successGreen),
                  SizedBox(width: 8.w),
                  Text(
                    'Verification',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.successGreen,
                    ),
                  ),
                ],
              ),
              Text(
                'STEP 5 OF 5',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.successGreen,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 20.h),

              // Upload CV
              _UploadSection(
                icon: Icons.description_outlined,
                title: 'Upload your CV',
                subtitle: 'Provide your latest professional resume detailing clinical history and specialized certifications.',
                uploadLabel: cvFileName ?? 'Click to select or drag here',
                uploadSub: 'PDF, DOC (Max 5MB)',
                hasFile: cvFileName != null,
                onTap: () => setState(() => cvFileName = 'my_cv.pdf'),
              ),
              SizedBox(height: 24.h),
              // Upload Certificates
              _UploadSection(
                icon: Icons.workspace_premium_outlined,
                title: 'Upload Certified Certificates',
                subtitle: 'Education, Professional Practice licenses, and Experience certificates from previous institutions.',
                uploadLabel: certFileNames.isEmpty ? 'Click to select or drag here' : '${certFileNames.length} file(s) selected',
                uploadSub: 'Multiple files supported (PDF, oPG)',
                hasFile: certFileNames.isNotEmpty,
                onTap: () => setState(() => certFileNames = ['cert1.pdf', 'cert2.pdf']),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RegistrationGreenButton(
                label: 'Registration',
                onTap: () => _showSuccessDialog(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: const BoxDecoration(color: kGreenLight, shape: BoxShape.circle),
              child: Icon(Icons.check_circle, color: kGreen, size: 48.w),
            ),
            SizedBox(height: 16.h),
            Text('Registration Submitted!', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: kTextDark)),
            SizedBox(height: 8.h),
            Text(
              'Your application has been submitted successfully. We\'ll review your documents and get back to you shortly.',
              textAlign: TextAlign.center,
              style: TextStyle(color: kTextGrey, fontSize: 14.sp),
            ),
            SizedBox(height: 20.h),
            RegistrationGreenButton(label: 'Done', onTap: () => Navigator.of(context).popUntil((r) => r.isFirst)),
          ],
        ),
      ),
    );
  }
}

class _UploadSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String uploadLabel;
  final String uploadSub;
  final bool hasFile;
  final VoidCallback onTap;

  const _UploadSection({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.uploadLabel,
    required this.uploadSub,
    required this.hasFile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: kGreen, size: 24.w),
            SizedBox(width: 8.w),
            Text(title, style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold, color: kTextDark)),
          ],
        ),
        SizedBox(height: 6.h),
        Text(subtitle, style: TextStyle(fontSize: 13.sp, color: kTextGrey, height: 1.4)),
        SizedBox(height: 12.h),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 28.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: hasFile ? kGreen : const Color(0xFFCCDDD4), style: BorderStyle.solid, width: hasFile ? 2 : 1),
            ),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: hasFile ? kGreenLight : const Color(0xFFEEF5FF),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    hasFile ? Icons.check_circle_outline : Icons.upload_file_outlined,
                    color: hasFile ? kGreen : const Color(0xFF5B8DEF),
                    size: 28.w,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(uploadLabel, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: hasFile ? kGreen : kTextDark)),
                SizedBox(height: 4.h),
                Text(uploadSub, style: TextStyle(fontSize: 12.sp, color: kTextGrey)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
