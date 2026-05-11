import 'package:flutter/material.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/front/items/card/SessionCard.dart';
import 'package:open_minds/front/items/text/SectionHeader.dart';
import 'package:open_minds/front/items/navigation/BottomNav.dart';

class MesSessionsPage extends StatelessWidget {
  const MesSessionsPage({super.key});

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
      body: SingleChildScrollView(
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
            SessionCard(
              session: SessionData(
                title: "Accueil des bénévoles",
                badge: "AUJOURD'HUI",
                badgeColor: const Color(0xFF10B981),
                date: '2 Mai 2026',
                time: '14h00 – 16h00',
                inscrits: 17,
                total: 18,
                progressColor: const Color(0xFF3B5BDB),
              ),
            ),

            const SizedBox(height: 20),

            // ── À VENIR ──
            const SectionHeader(label: 'À VENIR', color: Color(0xFF3B5BDB)),
            const SizedBox(height: 10),
            SessionCard(
              session: SessionData(
                title: "Gérer des situations difficiles",
                badge: '4 JOURS',
                badgeColor: const Color(0xFF6B7280),
                date: '10 Mai 2026',
                time: '09h00 – 12h00',
                inscrits: 8,
                total: 20,
                progressColor: const Color(0xFF3B5BDB),
              ),
            ),
            const SizedBox(height: 10),
            SessionCard(
              session: SessionData(
                title: "Atelier pratique : Écoute active",
                badge: '4 JOURS',
                badgeColor: const Color(0xFF6B7280),
                date: '15 Mai 2026',
                time: '14h00 – 17h00',
                inscrits: 15,
                total: 15,
                progressColor: const Color(0xFF10B981),
              ),
            ),

            const SizedBox(height: 20),

            // ── TERMINÉES ──
            const SectionHeader(label: 'TERMINÉES', color: Color(0xFF9CA3AF)),
            const SizedBox(height: 10),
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
            ),

            const SizedBox(height: 80),
          ],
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
