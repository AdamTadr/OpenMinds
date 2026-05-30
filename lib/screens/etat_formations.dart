import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/formation_participant_data.dart';
import 'package:open_minds/data/models/session_participant_data.dart';
import 'package:open_minds/data/user.dart';
import 'package:open_minds/front/items/card/FormationCard.dart';
import 'package:open_minds/front/items/card/SessionParticipantCard.dart';
import 'package:open_minds/front/items/navigation/BottomNav.dart';
import 'package:open_minds/screens/mes_sessions_page.dart';
import 'package:open_minds/screens/statistiques_page.dart';

class EtatFormationsScreen extends StatefulWidget {
  const EtatFormationsScreen({super.key});

  @override
  State<EtatFormationsScreen> createState() => _EtatFormationsScreenState();
}

class _EtatFormationsScreenState extends State<EtatFormationsScreen> {
  int _currentNavIndex = 1;

  bool _isLoading = true;
  String? _errorMessage;

  List<FormationParticipantData> _formations = [];
  List<SessionParticipantData> _sessions = [];

  final List<Map<String, dynamic>> _navItems = [
    {'icon': Icons.menu_book_outlined, 'label': 'Menu'},
    {'icon': Icons.check_box_outlined, 'label': 'Formations'},
    {'icon': Icons.person_outline, 'label': 'Paramètres'},
  ];

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/get_session_data.php"),
        body: {'token': User.currentUser?.token ?? ""},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          setState(() {
            _formations = (data['formations'] as List)
                .map((f) => FormationParticipantData.fromJson(f))
                .toList();
            _sessions = (data['sessions'] as List)
                .map((s) => SessionParticipantData.fromJson(s))
                .toList();
            _isLoading = false;
          });
        } else {
          setState(() {
            _errorMessage = data['message'] ?? 'Erreur inconnue.';
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = 'Erreur serveur (${response.statusCode}).';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Impossible de contacter le serveur.';
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _buildBody()),
            BottomNav(
              currentIndex: _currentNavIndex,
              items: _navItems,
              onTap: (i) => setState(() => _currentNavIndex = i),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48, color: AppColors.textHint),
            const SizedBox(height: 12),
            Text(_errorMessage!,
                style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 16),
            TextButton(
              onPressed: _loadData,
              child: const Text('Réessayer',
                  style: TextStyle(color: AppColors.primary)),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: _loadData,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Où en êtes-vous ?',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.bar_chart, color: AppColors.primary, size: 28),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StatistiquesPage()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              "Reprenez votre apprentissage là où vous l'avez laisser.",
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 32),

            _SectionTitle(
              title: 'Mes Formations',
              onToutVoir: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MesSessionsPage(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_formations.isEmpty)
              const _EmptyState(message: 'Aucune formation pour le moment.')
            else
              ..._formations.map(
                    (f) => FormationCard(
                  title: f.title,
                  status: f.status,
                  duration: '',
                  onTap: () {},
                ),
              ),
            const SizedBox(height: 28),

            _SectionTitle(
              title: 'Mes Sessions',
              onToutVoir: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MesSessionsPage(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_sessions.isEmpty)
              const _EmptyState(message: 'Aucune session pour le moment.')
            else
              ..._sessions.map(
                    (s) => SessionParticipantCard(session: s, onTap: () {}),
              ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback onToutVoir;

  const _SectionTitle({required this.title, required this.onToutVoir});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        GestureDetector(
          onTap: onToutVoir,
          child: const Text(
            'Tout voir',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;

  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        message,
        style: const TextStyle(color: AppColors.textHint, fontSize: 13),
      ),
    );
  }
}
