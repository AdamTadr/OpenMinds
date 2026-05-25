import 'package:flutter/material.dart';
import 'package:open_minds/data/api/session_api.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/front/items/card/SessionCard.dart';
import 'package:open_minds/front/items/text/SectionHeader.dart';
import 'package:open_minds/front/items/navigation/BottomNav.dart';

class MesSessionsPage extends StatefulWidget {
  const MesSessionsPage({super.key});

  @override
  State<MesSessionsPage> createState() => _MesSessionsPageState();
}

class _MesSessionsPageState extends State<MesSessionsPage> {
  List<SessionData> _todaySessions = [];
  List<SessionData> _upcomingSessions = [];
  List<SessionData> _finishedSessions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchSessions();
  }

  Future<void> _fetchSessions() async {
    setState(() => _isLoading = true);
    final results = await SessionApi.getSessions();
    setState(() {
      _todaySessions = results['today'] ?? [];
      _upcomingSessions = results['upcoming'] ?? [];
      _finishedSessions = results['finished'] ?? [];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Mes Sessions',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _fetchSessions,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Gérez vos sessions et vos participants.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                    ),
                    const SizedBox(height: 20),

                    // ── AUJOURD'HUI ──
                    const SectionHeader(label: '● AUJOURD\'HUI', color: Color(0xFF10B981)),
                    const SizedBox(height: 10),
                    if (_todaySessions.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Text('Aucune session aujourd\'hui', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      )
                    else
                      ..._todaySessions.map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: SessionCard(session: s),
                          )),

                    const SizedBox(height: 20),

                    // ── À VENIR ──
                    const SectionHeader(label: 'À VENIR', color: Color(0xFF3B5BDB)),
                    const SizedBox(height: 10),
                    if (_upcomingSessions.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Text('Aucune session à venir', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      )
                    else
                      ..._upcomingSessions.map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: SessionCard(session: s),
                          )),

                    const SizedBox(height: 20),

                    // ── TERMINÉES ──
                    const SectionHeader(label: 'TERMINÉES', color: Color(0xFF9CA3AF)),
                    const SizedBox(height: 10),
                    if (_finishedSessions.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: Text(
                            'Aucune session terminée',
                            style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                          ),
                        ),
                      )
                    else
                      ..._finishedSessions.map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: SessionCard(session: s),
                          )),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: BottomNav(
        currentIndex: 3,
        items: const [
          {'icon': Icons.home_outlined, 'label': 'Accueil'},
          {'icon': Icons.book_outlined, 'label': 'Formations'},
          {'icon': Icons.person_outline, 'label': 'Paramètres'},
        ],
      ),
    );
  }
}
