import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/certificate_model.dart';
import 'package:open_minds/data/models/user.dart';
import 'package:open_minds/data/user_service.dart';
import 'package:open_minds/front/items/card/certificat_card.dart';
import 'package:open_minds/front/items/card/ProfileHeader.dart';
import 'package:open_minds/front/items/card/ProfileStatsRow.dart';
import 'package:open_minds/front/items/card/SettingsCard.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import 'package:open_minds/front/screens/edit_profile_screen.dart';
import 'package:open_minds/front/screens/change_password_page.dart';
import 'package:open_minds/front/screens/certificat_detail_page.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? _user;
  List<CertificateModel> _certificates = [];
  bool _isLoading = true;

  final _service = UserService();

  @override
  void initState() {
    super.initState();
    _user = User.currentUser;
    _loadData();
  }

  Future<void> _loadData() async {
    final userId = User.currentUser?.id;
    if (userId == null) {
      setState(() => _isLoading = false);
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

      User.currentUser = freshUser;

      if (mounted) {
        setState(() {
          _user         = freshUser;
          _certificates = certs;
          _isLoading    = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        AppToast.show(context, 'Erreur de chargement : $e');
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

  @override
  Widget build(BuildContext context) {
    if (_user == null && _isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final user = _user ?? User.currentUser!;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F2F0),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ProfileHeader(user: user),
                const SizedBox(height: 32),
                ProfileStatsRow(user: user),
                const SizedBox(height: 36),
                
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'MON PROFIL',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Colors.grey.shade700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _certificates.isEmpty && !_isLoading
                    ? const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text("Aucun certificat obtenu", style: TextStyle(color: AppColors.textSecondary)),
                      )
                    : Column(
                        children: _certificates.map((c) => CertificatCard(
                          certificate: c,
                          onTap: () => _openCertificatePdf(context, c),
                        )).toList(),
                      ),
                ),
                
                const SizedBox(height: 32),
                
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'NOTIFICATIONS',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Colors.grey.shade700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                
                SettingsCard(
                  email: user.email,
                  onPersonalInformationTap: () => _openPersonalInformation(context),
                  onPasswordTap: () => _changePassword(context),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
