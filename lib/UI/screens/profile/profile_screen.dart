import 'package:flutter/material.dart';
import 'package:open_minds/UI/screens/profile/edit_profile_screen.dart';
import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/data/mock_profile_data.dart';
import 'package:open_minds/data/models/certificate_model.dart';
import 'package:open_minds/data/models/user_profile_model.dart';
import 'package:open_minds/UI/widgets/navigation/app_bottom_navigation_bar.dart';
import 'package:open_minds/UI/widgets/profile/certificate_card.dart';
import 'package:open_minds/UI/widgets/profile/profile_header.dart';
import 'package:open_minds/UI/widgets/profile/profile_section_title.dart';
import 'package:open_minds/UI/widgets/profile/profile_stats_row.dart';
import 'package:open_minds/UI/widgets/profile/settings_card.dart';
import 'package:open_minds/UI/screens/profile/certificat_detail_page.dart';
import 'package:open_minds/UI/screens/profile/change_password_page.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final UserProfileModel user = MockProfileData.user;
  final List<CertificateModel> certificates = MockProfileData.certificates;

  void _openPersonalInformation(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ouverture des informations personnelles...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditProfileScreen()),
    );
  }

  void _changePassword(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ouverture de la modification du mot de passe...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
    );
  }

  void _openCertificatePdf(BuildContext context, CertificateModel certificate) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Ouverture du PDF : ${certificate.title}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CertificatDetailPage(certificate: certificate),
      ),
    );
  }

  void _onBottomNavigationTap(BuildContext context, int index) {
    final labels = ['Menu', 'Formations', 'Paramètres'];

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigation vers : ${labels[index]}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileHeader(user: user),
              const SizedBox(height: 30),
              ProfileStatsRow(user: user),
              const SizedBox(height: 36),
              const ProfileSectionTitle(title: 'MON PROFIL'),
              const SizedBox(height: 12),
              CertificateCard(
                certificates: certificates,
                onPdfTap: (certificate) => _openCertificatePdf(
                  context,
                  certificate,
                ),
              ),
              const SizedBox(height: 34),
              const ProfileSectionTitle(title: 'NOTIFICATIONS'),
              const SizedBox(height: 12),
              SettingsCard(
                email: user.email,
                onPersonalInformationTap: () {
                  _openPersonalInformation(context);
                },
                onPasswordTap: () {
                  _changePassword(context);
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: 2,
        onItemSelected: (index) => _onBottomNavigationTap(context, index),
      ),
    );
  }
}
