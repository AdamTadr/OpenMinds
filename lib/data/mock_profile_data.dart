import '../models/certificate_model.dart';
import '../models/user_profile_model.dart';

class MockProfileData {
  const MockProfileData._();

  static const UserProfileModel user = UserProfileModel(
    id: 1,
    firstName: 'Marie',
    lastName: 'Lambert',
    email: 'marie.lambert@email.com',
    role: 'Bénévole',
    city: 'Paris',
    completedTrainingsCount: 4,
    certificatesCount: 3,
    averageScore: 87,
  );

  static final List<CertificateModel> certificates = [
    CertificateModel(
      courseId: 1,
      title: 'Accueil des bénévoles',
      validationDate: DateTime(2026, 4, 19),
      score: 87,
      pdfPath: '/mock/certificates/accueil_des_benevoles.pdf',
    ),

    CertificateModel(
      courseId: 2,
      title: 'Rôle du bénévole',
      validationDate: DateTime(2026, 4, 10),
      score: 91,
      pdfPath: '/mock/certificates/role_du_benevole.pdf',
    ),
  ];
}