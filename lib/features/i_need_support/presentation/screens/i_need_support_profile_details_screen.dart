import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/i_need_support/data/services/patient_service.dart';
import '../widgets/profile_details/profile_details_actions.dart';
import '../widgets/profile_details/profile_details_header.dart';
import '../widgets/profile_details/profile_photo_picker.dart';
import '../widgets/profile_details/profile_text_field.dart';

/// Profile Details screen — Refactored to support PDF Page 4 image upload flow.
class ProfileDetailsScreen extends StatefulWidget {
  const ProfileDetailsScreen({super.key});

  @override
  State<ProfileDetailsScreen> createState() => _ProfileDetailsScreenState();
}

class _ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  
  final PatientService _patientService = PatientService();
  final ImagePicker _picker = ImagePicker();
  
  bool _isLoading = true;
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    try {
      final result = await _patientService.getProfileDetails();
      if (!mounted) return;
      
      if (result['success'] == true) {
        final data = result['data'];
        _fullNameController.text = data['FullName'] ?? '';
        _emailController.text = data['Email'] ?? '';
        _phoneController.text = data['PhoneNumber'] ?? '';
        _profileImageUrl = data['ProfileImageUrl'];
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _onImagePick() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    setState(() => _isLoading = true);
    try {
      // PDF Flow: Pick -> Upload to Cloud (Simulated here) -> Get URL -> Save to API
      // TODO: Implement actual Cloudinary/AWS S3 upload service
      const String fakeUrl = "https://placeholder.com/user_profile.png";
      
      final result = await _patientService.updateProfile(profileImageUrl: fakeUrl);
      if (result['success'] == true) {
        setState(() => _profileImageUrl = fakeUrl);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _saveProfile() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    setState(() => _isLoading = true);
    try {
      final result = await _patientService.updateProfile(
        fullName: _fullNameController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        email: _emailController.text.trim(),
      );

      if (!mounted) return;

      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile saved successfully!'), backgroundColor: Colors.green),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Save failed'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.verticalBackgroundGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              ProfileDetailsHeader(onBack: () => Navigator.pop(context), onSave: _saveProfile),
              Expanded(
                child: _isLoading 
                  ? const Center(child: CircularProgressIndicator()) 
                  : SingleChildScrollView(
                      padding: EdgeInsets.all(20.w),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: _onImagePick,
                              child: ProfilePhotoPicker(picker: _picker, imageUrl: _profileImageUrl),
                            ),
                            SizedBox(height: 30.h),
                            ProfileTextField(
                              controller: _fullNameController,
                              label: 'Full Name',
                              hintText: 'Enter name',
                              // Requirement: Optional validators
                              validator: (v) => null, 
                            ),
                            SizedBox(height: 16.h),
                            ProfileTextField(
                              controller: _phoneController,
                              label: 'Phone Number',
                              hintText: 'Enter phone',
                              keyboardType: TextInputType.phone,
                            ),
                            SizedBox(height: 16.h),
                            ProfileTextField(
                              controller: _emailController,
                              label: 'Email',
                              hintText: 'Enter email',
                              keyboardType: TextInputType.emailAddress,
                            ),
                            SizedBox(height: 40.h),
                            ProfileDetailsActions(onCancel: () => Navigator.pop(context), onSave: _saveProfile),
                          ],
                        ),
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
