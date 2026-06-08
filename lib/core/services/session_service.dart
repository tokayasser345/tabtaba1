import 'dart:async';
import 'package:tabtaba/core/models/therapist_profile_model.dart';

class SessionService {
  Future<List<Therapist>> getDoctors({String? specialization}) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final doctors = <Therapist>[
      Therapist(
        id: 1,
        therapistGuid: 'therapist-1',
        fullName: 'Dr. Aya El Sayed',
        specialization: 'Anxiety',
        rating: 4.9,
        imageUrl: 'https://images.pexels.com/photos/1181690/pexels-photo-1181690.jpeg',
      ),
      Therapist(
        id: 2,
        therapistGuid: 'therapist-2',
        fullName: 'Dr. Omar Khalid',
        specialization: 'Depression',
        rating: 4.7,
        imageUrl: 'https://images.pexels.com/photos/3756673/pexels-photo-3756673.jpeg',
      ),
      Therapist(
        id: 3,
        therapistGuid: 'therapist-3',
        fullName: 'Dr. Nourhan Fahmy',
        specialization: 'ADHD',
        rating: 4.6,
        imageUrl: 'https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg',
      ),
    ];

    if (specialization == null || specialization.isEmpty) {
      return doctors;
    }

    return doctors.where((doctor) => doctor.specialization.toLowerCase().contains(specialization.toLowerCase())).toList();
  }
}
