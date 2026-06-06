import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/therapist_profile_model.dart';

class TherapistService {
  // Use a constant for BaseUrl, ideally from a config file
  static const String _baseUrl = 'http://10.0.2.2:5000'; // Replace with {{BaseUrl}}

  Future<TherapistProfileModel> getTherapistProfile(String id) async {
    try {
      // Endpoint: GET {{BaseUrl}}/api/Sessions/profile-Therapist/{{id}}
      final response = await http.get(
        Uri.parse('$_baseUrl/api/Sessions/profile-Therapist/$id'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TherapistProfileModel.fromJson(data);
      } else {
        throw Exception('Failed to load therapist profile: ${response.statusCode}');
      }
    } catch (e) {
      // For now, providing dummy data if the API is not ready or fails
      // In production, you would handle this error properly
      return _getDummyProfile(id);
    }
  }

  // Helper for development until API is fully integrated
  Future<TherapistProfileModel> _getDummyProfile(String id) async {
    await Future.delayed(const Duration(seconds: 2));
    final intId = int.tryParse(id) ?? 0;
    return TherapistProfileModel(
      id: intId,
      therapistGuid: 'guid-12345',
      fullName: 'Dr. Ahmed Hassan',
      specialization: 'Clinical Psychologist',
      rating: 4.8,
      reviewsCount: 120,
      bio: 'With over 8 years of dedicated clinical experience, Dr. Hassan specializes in cognitive-behavioral therapy for young adults. His approach combines empathetic listening with practical, evidence-based strategies to navigate life\'s most complex transitions and mental health challenges.',
      imageUrl: 'assets/profile/dr.png',
      yearsOfExperience: '+8 years',
      educationSummary: 'CBT Certified',
      specialties: ['Anxiety', 'Depression', 'OCD', 'ADHD'],
      matchPercentage: 92,
      educationCertifications: [
        EducationItem(title: 'Cairo University', subtitle: 'BSc in Psychology, Faculty of Arts', iconType: 'school'),
        EducationItem(title: 'Certified CBT Therapist', subtitle: 'International Association of Cognitive Therapies', iconType: 'verified_user'),
      ],
      availability: [
        DaySlots(day: 'MON', date: '12', slots: [
          TimeSlot(time: '10:00 AM', available: true),
          TimeSlot(time: '01:00 PM', available: false),
          TimeSlot(time: '06:00 PM', available: true),
        ]),
        DaySlots(day: 'TUE', date: '13', slots: [
          TimeSlot(time: '09:00 AM', available: true),
          TimeSlot(time: '11:00 AM', available: true),
        ]),
      ],
      patientReviews: [
        ReviewItem(rating: 5, comment: 'Very helpful and understanding. Dr. Ahmed helped me realize behavioral patterns I never noticed before.', patientName: 'Anonymous'),
      ],
    );
  }
}
