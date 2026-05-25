import 'package:flutter/material.dart';
import 'package:open_minds/UI/screens/profile/edit_profile_screen.dart';
import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/data/models/certificate_model.dart';
import 'package:open_minds/UI/widgets/navigation/app_bottom_navigation_bar.dart';
import 'package:open_minds/UI/widgets/profile/certificate_card.dart';
import 'package:open_minds/UI/widgets/profile/profile_header.dart';
import 'package:open_minds/UI/widgets/profile/profile_section_title.dart';
import 'package:open_minds/UI/widgets/profile/profile_stats_row.dart';
import 'package:open_minds/UI/widgets/profile/settings_card.dart';
import 'package:open_minds/UI/screens/profile/certificat_detail_page.dart';
import 'package:open_minds/UI/screens/profile/change_password_page.dart';
import '../../../data/user.dart';
import '../../../data/user_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? _user;
  List<CertificateModel> _certificates = [];
  bool _isLoading = true;
  String? _error;

  final _service = UserService();

  @override
  void initState() {
    super.initState();
    // Affiche immédiatement ce qu'on a depuis le login
    _user = User.currentUser;
    _loadData();
  }

  Future<void> _loadData() async {
    final userId = User.currentUser?.id;
    if (userId == null) {
      setState(() {
        _isLoading = false;
        _error = 'Utilisateur non connecté.';
      });
      return;
    }

    setState(() => _isLoading = true);

    try {
      final results = await Future.wait([
        _service.getUserProfile(userId),
        _service.getCertificates(userId),
      ]);

      final freshUser = results[0] as User;
      final certs     = results[1] as List<CertificateModel>;

      // Met à jour le singleton global avec les stats fraîches
      User.currentUser = freshUser;

      if (mounted) {
        setState(() {
          _user         = freshUser;
          _certificates = certs;
          _isLoading    = false;
          _error        = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur de chargement : $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _openPersonalInformation(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditProfileScreen()),
    ).then((_) => _loadData());
  }

  void _changePassword(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
    );
  }

  void _openCertificatePdf(BuildContext context, CertificateModel certificate) {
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
    // Chargement initial sans aucune donnée
    if (_user == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Erreur sans données disponibles
    if (_error != null && _user == null) {
      return Scaffold(
        body: Center(
          child: Text(_error!, style: const TextStyle(color: Colors.red)),
        ),
      );
    }

    final user = _user!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileHeader(user: user),
                const SizedBox(height: 30),
                _isLoading
                    ? const SizedBox(
                        height: 80,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : ProfileStatsRow(user: user),
                const SizedBox(height: 36),
                const ProfileSectionTitle(title: 'MON PROFIL'),
                const SizedBox(height: 12),
                _isLoading
                    ? const SizedBox(
                        height: 80,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : CertificateCard(
                        certificates: _certificates,
                        onPdfTap: (c) => _openCertificatePdf(context, c),
                      ),
                const SizedBox(height: 34),
                const ProfileSectionTitle(title: 'NOTIFICATIONS'),
                const SizedBox(height: 12),
                SettingsCard(
                  email: user.email,
                  onPersonalInformationTap: () => _openPersonalInformation(context),
                  onPasswordTap: () => _changePassword(context),
                ),
              ],
            ),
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