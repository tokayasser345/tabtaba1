import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePhotoPicker extends StatefulWidget {
  const ProfilePhotoPicker({
    super.key,
    required this.picker,
    this.onImagePicked,
  });

  final ImagePicker picker;
  final ValueChanged<File?>? onImagePicked;

  @override
  State<ProfilePhotoPicker> createState() => _ProfilePhotoPickerState();
}

class _ProfilePhotoPickerState extends State<ProfilePhotoPicker> {
  File? _pickedImageFile;

  Future<void> _pickProfileImage() async {
    final XFile? picked = await widget.picker.pickImage(
      source: ImageSource.gallery,
    );
    if (picked == null) return;

    setState(() {
      _pickedImageFile = File(picked.path);
    });

    widget.onImagePicked?.call(_pickedImageFile);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 60.r,
          backgroundColor: Colors.grey[300],
          backgroundImage: _pickedImageFile != null
              ? FileImage(_pickedImageFile!)
              : const NetworkImage('https://i.pravatar.cc/150?img=32'),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            onTap: _pickProfileImage,
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: const BoxDecoration(
                color: Color(0xFF4CAF50),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.edit, color: Colors.white, size: 18),
            ),
          ),
        ),
      ],
    );
  }
}
