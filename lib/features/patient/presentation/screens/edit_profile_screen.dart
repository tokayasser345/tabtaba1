import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tabtaba/core/services/profile_image_upload_service.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/utils/date_formatter.dart';
import 'package:tabtaba/core/widgets/branded_shimmer.dart';
import 'package:tabtaba/features/patient/data/models/patient_profile_response.dart';
import 'package:tabtaba/features/patient/data/models/update_user_profile_command.dart';
import 'package:tabtaba/features/patient/data/services/patient_service.dart';

/// Edit patient profile — PUT /api/Patient/update-profile (PDF Page 27).
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final PatientService _patientService = PatientService();
  final ProfileImageUploadService _uploadService = ProfileImageUploadService();
  final ImagePicker _picker = ImagePicker();

  bool _isLoading = true;
  bool _isSaving = false;
  bool _isUploadingImage = false;
  double _uploadProgress = 0;

  File? _pickedImageFile;
  String? _profileImageUrl;

  DateTime? _dateOfBirth;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _fetchProfile() async {
    setState(() => _isLoading = true);
    final result = await _patientService.getProfileDetails();
    if (!mounted) return;

    setState(() {
      _isLoading = false;
      if (result['success'] == true && result['data'] is PatientProfileResponse) {
        final profile = result['data'] as PatientProfileResponse;
        _nameController.text = profile.fullName;
        _emailController.text = profile.email;
        _phoneController.text = profile.phoneNumber;
        _profileImageUrl = profile.profileImageUrl;
        _dateOfBirth = profile.dateOfBirth ?? DateTime(2000, 1, 1);
      }
    });
  }

  Future<void> _pickAndUploadImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (picked == null || !mounted) return;

    final file = File(picked.path);
    setState(() {
      _pickedImageFile = file;
      _isUploadingImage = true;
      _uploadProgress = 0;
    });

    try {
      final url = await _uploadService.uploadProfileImage(
        file,
        onProgress: (sent, total) {
          if (mounted && total > 0) {
            setState(() => _uploadProgress = sent / total);
          }
        },
      );
      if (!mounted) return;
      setState(() {
        _profileImageUrl = url;
        _isUploadingImage = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isUploadingImage = false;
        _pickedImageFile = null;
      });
      _showSnackBar(e.toString().replaceFirst('Exception: ', ''), isError: true);
    }
  }

  Future<void> _selectDateOfBirth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth ?? DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _dateOfBirth = picked);
    }
  }

  Future<void> _saveProfile() async {
    if (_isUploadingImage) {
      _showSnackBar('Please wait for the image upload to finish.', isError: true);
      return;
    }

    setState(() => _isSaving = true);

    final dob = _dateOfBirth ?? DateTime(2000, 1, 1);
    final command = UpdateUserProfileCommand(
      fullName: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      dateOfBirth: ApiDateFormatter.toIso8601Utc(dob),
      profileImageUrl: _profileImageUrl,
    );

    try {
      final result = await _patientService.updateProfile(command);

      if (!mounted) return;
      setState(() => _isSaving = false);

      if (result['success'] == true) {
        _showSnackBar('Profile saved successfully!', isError: false);
        Navigator.pop(context, true);
        return;
      }

      debugPrint('--- PROFILE SAVE ERROR ---');
      debugPrint(result.toString());

      _showSnackBar(
        result['message']?.toString() ?? 'Failed to save profile',
        isError: true,
      );
    } catch (e, stack) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      debugPrint('--- PROFILE SAVE EXCEPTION ---');
      debugPrint(e.toString());
      debugPrint(stack.toString());
      _showSnackBar('An unexpected error occurred: $e', isError: true);
    }
  }

  void _showSnackBar(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : AppColors.primary,
      ),
    );
  }

  Widget _buildAvatar() {
    ImageProvider? imageProvider;
    if (_pickedImageFile != null) {
      imageProvider = FileImage(_pickedImageFile!);
    } else if (_profileImageUrl != null && _profileImageUrl!.startsWith('http')) {
      imageProvider = NetworkImage(_profileImageUrl!);
    }

    return GestureDetector(
      onTap: _isUploadingImage ? null : _pickAndUploadImage,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            radius: 52.r,
            backgroundColor: AppColors.primaryLight,
            backgroundImage: imageProvider,
            child: imageProvider == null
                ? Icon(Icons.person, size: 52.w, color: AppColors.primary)
                : null,
          ),
          if (_isUploadingImage)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.45),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SizedBox(
                    width: 36.w,
                    height: 36.w,
                    child: CircularProgressIndicator(
                      value: _uploadProgress > 0 ? _uploadProgress : null,
                      color: Colors.white,
                      strokeWidth: 3,
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.camera_alt, color: Colors.white, size: 18.w),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _isLoading
                    ? BrandedShimmer(
                        child: Padding(
                          padding: EdgeInsets.all(20.w),
                          child: Column(
                            children: [
                              CircleAvatar(radius: 52.r, backgroundColor: Colors.white),
                              SizedBox(height: 24.h),
                              Container(
                                height: 48.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: EdgeInsets.all(20.w),
                        child: Column(
                          children: [
                            _buildAvatar(),
                            SizedBox(height: 8.h),
                            Text(
                              'Tap to change photo',
                              style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey),
                            ),
                            SizedBox(height: 24.h),
                            _field('Full Name', _nameController),
                            SizedBox(height: 16.h),
                            _field('Email', _emailController,
                                keyboard: TextInputType.emailAddress),
                            SizedBox(height: 16.h),
                            _field('Phone Number', _phoneController,
                                keyboard: TextInputType.phone),
                            SizedBox(height: 16.h),
                            InkWell(
                              onTap: _selectDateOfBirth,
                              borderRadius: BorderRadius.circular(12.r),
                              child: InputDecorator(
                                decoration: InputDecoration(
                                  labelText: 'Date of Birth',
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                child: Text(
                                  _dateOfBirth != null
                                      ? ApiDateFormatter.toIso8601Utc(_dateOfBirth!)
                                      : 'Select date',
                                  style: TextStyle(fontSize: 14.sp),
                                ),
                              ),
                            ),
                            SizedBox(height: 32.h),
                            SizedBox(
                              width: double.infinity,
                              height: 50.h,
                              child: ElevatedButton(
                                onPressed: (_isSaving || _isUploadingImage)
                                    ? null
                                    : _saveProfile,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                ),
                                child: _isSaving
                                    ? SizedBox(
                                        width: 22.w,
                                        height: 22.w,
                                        child: const CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Text(
                                        'Save Profile',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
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

  Widget _field(String label, TextEditingController controller,
      {TextInputType? keyboard}) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
