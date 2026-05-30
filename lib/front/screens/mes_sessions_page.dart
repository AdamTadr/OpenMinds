import 'package:flutter/material.dart';
import 'package:open_minds/data/api/session_api.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/front/items/card/SessionCard.dart';
import 'package:open_minds/front/screens/session_management_screen.dart';

class MesSessionsPage extends StatefulWidget {
  const MesSessionsPage({super.key});

  @override
  State<MesSessionsPage> createState() => MesSessionsPageState();
}

class MesSessionsPageState extends State<MesSessionsPage> {
  List<SessionData> _allSessions = [];
  bool _isLoading = true;
  String? _debugError;

  @override
  void initState() {
    super.initState();
    _fetchSessions();
  }

  Future<void> _fetchSessions() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _debugError = null;
    });

    try {
      // Correction : On utilise getManagedSessions pour les formateurs et admins
      final results = await SessionApi.getManagedSessions();
      if (!mounted) return;
      setState(() {
        _allSessions = [
          ...(results['today'] ?? []),
          ...(results['upcoming'] ?? []),
          ...(results['finished'] ?? []),
        ];
        _isLoading = false;
        if (_allSessions.isEmpty) _debugError = "Aucune session à gérer trouvée.";
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _debugError = "Erreur: $e";
      });
    }
  }

  void _goToDetail(SessionData session) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SessionManagementScreen(session: session),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sessionsEnCours = _allSessions.where((s) => s.status == SessionStatus.inProgress).toList();
    final sessionsAVenir = _allSessions.where((s) => s.status == SessionStatus.notStarted).toList();
    final sessionsTerminees = _allSessions.where((s) => s.status == SessionStatus.finished).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _fetchSessions,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mes Sessions',
                        style: TextStyle(
                          color: Color(0xFF1A3B5D),
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Gérez vos sessions et vos participants.',
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 48),

                      if (sessionsEnCours.isNotEmpty) ...[
                        _buildSectionHeader('EN COURS', const Color(0xFF10B981), hasDot: true),
                        const SizedBox(height: 16),
                        ...sessionsEnCours.map((s) => SessionCard(session: s, onTap: () => _goToDetail(s))),
                        const SizedBox(height: 32),
                      ],

                      _buildSectionHeader('À VENIR', const Color(0xFF9CA3AF), hasDot: true),
                      const SizedBox(height: 16),
                      if (sessionsAVenir.isEmpty)
                        const Text('Aucune session à venir', style: TextStyle(color: Colors.grey))
                      else
                        ...sessionsAVenir.map((s) => SessionCard(session: s, onTap: () => _goToDetail(s))),

                      const SizedBox(height: 32),

                      if (sessionsTerminees.isNotEmpty) ...[
                        _buildSectionHeader('TERMINÉES', const Color(0xFFEF4444), hasDot: true),
                        const SizedBox(height: 16),
                        ...sessionsTerminees.map((s) => SessionCard(session: s, onTap: () => _goToDetail(s))),
                      ],

                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildSectionHeader(String label, Color color, {bool hasDot = false}) {
    return Row(
      children: [
        if (hasDot) ...[
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 10),
        ],
        Text(
          label,
          style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 1.2),
        ),
      ],
    );
  }
}
