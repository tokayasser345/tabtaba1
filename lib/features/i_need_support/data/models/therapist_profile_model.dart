class Therapist {
  final int id;
  final String therapistGuid; // Added GUID for schedule API
  final String fullName;
  final String specialization;
  final double rating;
  final String imageUrl;

  Therapist({
    required this.id,
    required this.therapistGuid,
    required this.fullName,
    required this.specialization,
    required this.rating,
    required this.imageUrl,
  });

  factory Therapist.fromJson(Map<String, dynamic> json) {
    return Therapist(
      id: json['Id'] is int
          ? json['Id'] as int
          : int.tryParse((json['Id'] ?? json['id'])?.toString() ?? '0') ?? 0,
      therapistGuid: (json['Id'] ?? json['therapistGuid'] ?? json['guid'] ?? '')
          .toString(),
      fullName: (json['Name'] ??
              json['FullName'] ??
              json['fullName'] ??
              json['name'] ??
              'Unknown Doctor')
          .toString(),
      specialization: (json['Specialization'] ??
              json['specialization'] ??
              json['Title'] ??
              json['title'] ??
              'Psychologist')
          .toString(),
      rating: _toDouble(json['Rating'] ?? json['rating']),
      imageUrl: (json['ImageUrl'] ??
              json['ProfilePictureUrl'] ??
              json['imageUrl'] ??
              json['image'] ??
              '')
          .toString(),
    );
  }

  static double _toDouble(dynamic v) {
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '') ?? 0;
  }
}

class TherapistProfileModel extends Therapist {
  final int reviewsCount;
  final String bio;
  final String yearsOfExperience;
  final String educationSummary;
  final List<String> specialties;
  final List<EducationItem> educationCertifications;
  final List<DaySlots> availability;
  final List<ReviewItem> patientReviews;
  final int matchPercentage;

  TherapistProfileModel({
    required super.id,
    required super.therapistGuid,
    required super.fullName,
    required super.specialization,
    required super.rating,
    required super.imageUrl,
    required this.reviewsCount,
    required this.bio,
    required this.yearsOfExperience,
    required this.educationSummary,
    required this.specialties,
    required this.educationCertifications,
    required this.availability,
    required this.patientReviews,
    this.matchPercentage = 0,
  });

  factory TherapistProfileModel.fromJson(Map<String, dynamic> json) {
    return TherapistProfileModel(
      id: json['DoctorIntId'] is int
          ? json['DoctorIntId'] as int
          : int.tryParse((json['DoctorIntId'] ?? json['id'])?.toString() ?? '0') ??
              0,
      therapistGuid: (json['Id'] ?? json['therapistGuid'] ?? json['guid'] ?? '')
          .toString(),
      fullName: (json['FullName'] ?? json['fullName'] ?? json['name'] ?? '')
          .toString(),
      specialization: (json['Title'] ??
              json['Specialization'] ??
              json['specialization'] ??
              json['title'] ??
              'Psychologist')
          .toString(),
      rating: Therapist._toDouble(json['Rating'] ?? json['rating']),
      imageUrl: (json['ProfilePictureUrl'] ??
              json['imageUrl'] ??
              json['image'] ??
              '')
          .toString(),
      reviewsCount: json['ReviewsCount'] ?? json['reviewsCount'] ?? 0,
      bio: (json['Description'] ?? json['bio'] ?? '').toString(),
      yearsOfExperience:
          (json['ExperienceLabel'] ?? json['yearsOfExperience'] ?? '').toString(),
      educationSummary:
          (json['EducationLabel'] ?? json['education_summary'] ?? '').toString(),
      specialties: List<String>.from(
        json['SpecialtyTags'] ?? json['specialties'] ?? [],
      ),
      educationCertifications:
          (json['Certificates'] ?? json['education_certifications'] as List? ?? [])
              .whereType<Map>()
              .map((e) => EducationItem.fromJson(Map<String, dynamic>.from(e)))
              .toList(),
      availability: (json['WeeklyAvailableSlots'] ??
              json['availability'] as List? ??
              [])
          .whereType<Map>()
          .map((e) => DaySlots.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      patientReviews: (json['TopReviews'] ?? json['patient_reviews'] as List? ?? [])
          .whereType<Map>()
          .map((e) => ReviewItem.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      matchPercentage: json['MatchPercentage'] ?? json['match_percentage'] ?? 0,
    );
  }
}

class EducationItem {
  final String title;
  final String subtitle;
  final String iconType;

  EducationItem({required this.title, required this.subtitle, required this.iconType});

  factory EducationItem.fromJson(Map<String, dynamic> json) {
    return EducationItem(
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      iconType: json['icon_type'] ?? 'school',
    );
  }
}

class DaySlots {
  final String day;
  final String date;
  final List<TimeSlot> slots;

  DaySlots({required this.day, required this.date, required this.slots});

  factory DaySlots.fromJson(Map<String, dynamic> json) {
    return DaySlots(
      day: json['day'] ?? '',
      date: json['date'] ?? '',
      slots: (json['slots'] as List? ?? [])
          .map((e) => TimeSlot.fromJson(e))
          .toList(),
    );
  }
}

class TimeSlot {
  final String time;
  final bool available;

  TimeSlot({required this.time, required this.available});

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      time: json['time'] ?? '',
      available: json['available'] ?? false,
    );
  }
}

class ReviewItem {
  final double rating;
  final String comment;
  final String patientName;

  ReviewItem({required this.rating, required this.comment, this.patientName = 'Anonymous'});

  factory ReviewItem.fromJson(Map<String, dynamic> json) {
    return ReviewItem(
      rating: (json['rating'] ?? 0).toDouble(),
      comment: json['comment'] ?? '',
      patientName: json['patient_name'] ?? 'Anonymous',
    );
  }
}
