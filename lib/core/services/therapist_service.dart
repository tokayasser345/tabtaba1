import 'dart:async';
import 'package:tabtaba/core/models/therapist_profile_model.dart';

class TherapistService {
  Future<TherapistProfileModel> getTherapistProfile(String profileId) async {
    await Future.delayed(const Duration(milliseconds: 450));
    return TherapistProfileModel(
      id: int.tryParse(profileId) ?? 1,
      therapistGuid: profileId,
      fullName: 'Dr. Sarah Ahmed',
      specialization: 'Clinical Psychologist',
      rating: 4.8,
      imageUrl: 'https://images.pexels.com/photos/1181690/pexels-photo-1181690.jpeg',
      reviewsCount: 127,
      bio: 'Compassionate therapist helping individuals build resilience and balance.',
      yearsOfExperience: '10 years experience',
      educationSummary: 'MSc Clinical Psychology, University of Cairo',
      specialties: ['Anxiety', 'Depression', 'Stress Management'],
      educationCertifications: [
        EducationItem(title: 'MSc Psychology', subtitle: 'University of Cairo', iconType: 'school'),
      ],
      availability: [
        DaySlots(
          day: 'Mon',
          date: 'May 20',
          slots: [
            TimeSlot(time: '10:00', available: true),
            TimeSlot(time: '12:00', available: false),
          ],
        ),
        DaySlots(
          day: 'Tue',
          date: 'May 21',
          slots: [
            TimeSlot(time: '09:00', available: true),
            TimeSlot(time: '14:00', available: true),
          ],
        ),
      ],
      patientReviews: [
        ReviewItem(rating: 4.9, comment: 'Very supportive and attentive.', patientName: 'M. Hassan'),
      ],
      matchPercentage: 92,
    );
  }
}
