import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:file_picker/file_picker.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

class TherapistRegistrationDocumentsScreen extends StatefulWidget {
  const TherapistRegistrationDocumentsScreen({super.key});

  @override
  State<TherapistRegistrationDocumentsScreen> createState() => _TherapistRegistrationDocumentsScreenState();
}

class _TherapistRegistrationDocumentsScreenState extends State<TherapistRegistrationDocumentsScreen> {
  String? cvFileName;
  List<String> certFileNames = [];

  Future<void> _pickCV() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
      );

      if (result != null) {
        PlatformFile file = result.files.first;

        // Max size 5MB (5 * 1024 * 1024 bytes)
        if (file.size > 5 * 1024 * 1024) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('File size exceeds 5MB limit.'),
                backgroundColor: Colors.red,
              ),
            );
          }
          return;
        }

        setState(() {
          cvFileName = file.name;
        });
      }
    } catch (e) {
      debugPrint('Error picking CV: $e');
    }
  }

  Future<void> _pickCertificates() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (result != null) {
        setState(() {
          certFileNames = result.files.map((file) => file.name).toList();
        });
      }
    } catch (e) {
      debugPrint('Error picking certificates: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationScaffold(
      body: SafeArea(
        child: Column(
          children: [
            const TherapistRegistrationHeader(
              currentStep: 5,
              title: 'Verification',
              titleIcon: Icons.verified_user_outlined,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.w),
                  margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Upload CV
                      _UploadSection(
                        icon: Icons.description_outlined,
                        title: 'Upload your CV',
                        subtitle: 'Provide your latest professional resume detailing clinical history and specialized certifications.',
                        uploadLabel: cvFileName ?? 'Click to select or drag here',
                        uploadSub: 'PDF, DOC (Max 5MB)',
                        hasFile: cvFileName != null,
                        onTap: _pickCV,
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
                        onTap: _pickCertificates,
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        child: SafeArea(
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
            RegistrationGreenButton(
              label: 'Done',
              onTap: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/therapist-tabs',
                      (Route<dynamic> route) => false,
                );
              },
            ),          ],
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
