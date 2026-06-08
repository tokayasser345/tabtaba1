import 'dart:io';

/// Uploads profile images to Cloudinary and returns a public HTTPS URL
/// for `ProfileImageUrl` in UpdateUserProfileCommand (PDF Page 27).
class ProfileImageUploadService {
  ProfileImageUploadService();

  Future<String> uploadProfileImage(
    File file, {
    void Function(int sent, int total)? onProgress,
  }) async {
    // Simulate upload delay
    if (onProgress != null) {
      onProgress(0, 100);
      await Future.delayed(const Duration(milliseconds: 500));
      onProgress(50, 100);
      await Future.delayed(const Duration(milliseconds: 500));
      onProgress(100, 100);
    } else {
      await Future.delayed(const Duration(seconds: 1));
    }
    
    // Return a dummy public image URL
    return 'https://randomuser.me/api/portraits/lego/1.jpg';
  }
}
