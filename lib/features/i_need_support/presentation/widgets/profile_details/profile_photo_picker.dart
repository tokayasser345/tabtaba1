import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class ProfilePhotoPicker extends StatefulWidget {
  const ProfilePhotoPicker({
    super.key,
    required this.picker,
    this.initialImageUrl,
    this.isUploading = false,
    this.uploadProgress = 0,
    this.onImagePicked,
  });

  final ImagePicker picker;
  final String? initialImageUrl;
  final bool isUploading;
  final double uploadProgress;
  final ValueChanged<File?>? onImagePicked;

  @override
  State<ProfilePhotoPicker> createState() => _ProfilePhotoPickerState();
}

class _ProfilePhotoPickerState extends State<ProfilePhotoPicker> {
  File? _pickedImageFile;

  Future<void> _pickProfileImage() async {
    if (widget.isUploading) return;
    final picked = await widget.picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() => _pickedImageFile = File(picked.path));
    widget.onImagePicked?.call(_pickedImageFile);
  }

  @override
  Widget build(BuildContext context) {
    ImageProvider? provider;
    if (_pickedImageFile != null) {
      provider = FileImage(_pickedImageFile!);
    } else if (widget.initialImageUrl != null &&
        widget.initialImageUrl!.startsWith('http')) {
      provider = NetworkImage(widget.initialImageUrl!);
    }

    return Stack(
      children: [
        CircleAvatar(
          radius: 60.r,
          backgroundColor: AppColors.primaryLight,
          backgroundImage: provider,
          child: provider == null
              ? Icon(Icons.person, size: 60.w, color: AppColors.primary)
              : null,
        ),
        if (widget.isUploading)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.45),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: CircularProgressIndicator(
                  value: widget.uploadProgress > 0 ? widget.uploadProgress : null,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            onTap: _pickProfileImage,
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.edit, color: Colors.white, size: 18.w),
            ),
          ),
        ),
      ],
    );
  }
}
