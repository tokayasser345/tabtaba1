import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import '../widgets/profile_details/profile_date_field.dart';
import '../widgets/profile_details/profile_details_actions.dart';
import '../widgets/profile_details/profile_details_header.dart';
import '../widgets/profile_details/profile_photo_picker.dart';
import '../widgets/profile_details/profile_text_field.dart';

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
  final _dobController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  File? _pickedImageFile;

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    super.dispose();
  }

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
              ProfileDetailsHeader(
                onBack: () => Navigator.pop(context),
                onSave: _saveProfile,
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20.w),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        ProfilePhotoPicker(
                          picker: _picker,
                          onImagePicked: (file) {
                            setState(() => _pickedImageFile = file);
                          },
                        ),
                        SizedBox(height: 30.h),

                        ProfileTextField(
                          controller: _fullNameController,
                          label: 'Full Name',
                          hintText: 'Toka Yasser',
                          validator: (value) {
                            final v = value?.trim() ?? '';
                            if (v.isEmpty) return 'Full name is required';
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),

                        ProfileTextField(
                          controller: _phoneController,
                          label: 'Phone Number',
                          hintText: '01012280268',
                          keyboardType: TextInputType.phone,
                        ),
                        SizedBox(height: 16.h),

                        ProfileTextField(
                          controller: _emailController,
                          label: 'Email',
                          hintText: 'tokayasser@gamil.com',
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            final v = value?.trim() ?? '';
                            if (v.isEmpty) return 'Email is required';
                            if (!v.contains('@')) return 'Enter a valid email';
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),

                        ProfileDateField(
                          controller: _dobController,
                          onTap: () => _selectDate(context),
                        ),
                        SizedBox(height: 40.h),

                        ProfileDetailsActions(
                          onCancel: () => Navigator.pop(context),
                          onSave: _saveProfile,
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
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text =
            '${picked.day.toString().padLeft(2, '0')} / ${picked.month.toString().padLeft(2, '0')} / ${picked.year}';
      });
    }
  }

  void _saveProfile() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    if (_pickedImageFile != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile image updated. Saving...'),
          backgroundColor: Color(0xFF4CAF50),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile saved successfully!'),
          backgroundColor: Color(0xFF4CAF50),
        ),
      );
    }
  }
}
