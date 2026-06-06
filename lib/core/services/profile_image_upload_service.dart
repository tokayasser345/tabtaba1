import 'dart:io';

import 'package:dio/dio.dart';
import 'package:tabtaba/core/constants/upload_config.dart';

/// Uploads profile images to Cloudinary and returns a public HTTPS URL
/// for `ProfileImageUrl` in UpdateUserProfileCommand (PDF Page 27).
class ProfileImageUploadService {
  ProfileImageUploadService({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;

  Future<String> uploadProfileImage(
    File file, {
    void Function(int sent, int total)? onProgress,
  }) async {
    if (!UploadConfig.isConfigured) {
      throw Exception(
        'Image upload is not configured. Set Cloudinary credentials in UploadConfig.',
      );
    }

    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        file.path,
        filename: file.path.split(Platform.pathSeparator).last,
      ),
      'upload_preset': UploadConfig.cloudinaryUploadPreset,
    });

    final response = await _dio.post<Map<String, dynamic>>(
      'https://api.cloudinary.com/v1_1/${UploadConfig.cloudinaryCloudName}/image/upload',
      data: formData,
      onSendProgress: onProgress,
    );

    final url = response.data?['secure_url'] as String?;
    if (url == null || url.isEmpty) {
      throw Exception('Upload succeeded but no image URL was returned.');
    }
    return url;
  }
}
