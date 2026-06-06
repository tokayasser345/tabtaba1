/// Cloudinary unsigned upload — configure for profile image uploads.
///
/// Create an unsigned upload preset in Cloudinary dashboard, then set values here.
/// PUT /api/Patient/update-profile expects `ProfileImageUrl` (PDF Page 27).
class UploadConfig {
  UploadConfig._();

  static const String cloudinaryCloudName = '';
  static const String cloudinaryUploadPreset = '';

  static bool get isConfigured =>
      cloudinaryCloudName.isNotEmpty && cloudinaryUploadPreset.isNotEmpty;
}
