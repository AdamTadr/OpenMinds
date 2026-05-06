import 'package:flutter/material.dart';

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
            _SectionHeader(label: '● AUJOURD\'HUI', color: const Color(0xFF10B981)),
            const SizedBox(height: 10),
            _SessionCard(
              title: "Accueil des bénévoles",
              badge: "AUJOURD'HUI",
              badgeColor: const Color(0xFF10B981),
              date: '2 Mai 2026',
              time: '14h00 – 16h00',
              inscrits: 17,
              total: 18,
              progressColor: const Color(0xFF3B5BDB),
            ),

            const SizedBox(height: 20),

            // ── À VENIR ──
            _SectionHeader(label: 'À VENIR', color: const Color(0xFF3B5BDB)),
            const SizedBox(height: 10),
            _SessionCard(
              title: "Gérer des situations difficiles",
              badge: '4 JOURS',
              badgeColor: const Color(0xFF6B7280),
              date: '10 Mai 2026',
              time: '09h00 – 12h00',
              inscrits: 8,
              total: 20,
              progressColor: const Color(0xFF3B5BDB),
            ),
            const SizedBox(height: 10),
            _SessionCard(
              title: "Atelier pratique : Écoute active",
              badge: '4 JOURS',
              badgeColor: const Color(0xFF6B7280),
              date: '15 Mai 2026',
              time: '14h00 – 17h00',
              inscrits: 15,
              total: 15,
              progressColor: const Color(0xFF10B981),
            ),

            const SizedBox(height: 20),

            // ── TERMINÉES ──
            _SectionHeader(label: 'TERMINÉES', color: const Color(0xFF9CA3AF)),
            const SizedBox(height: 10),
            // Empty state placeholder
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
      bottomNavigationBar: _BottomNav(currentIndex: 3),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final Color color;

  const _SectionHeader({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: 1,
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final String title;
  final String badge;
  final Color badgeColor;
  final String date;
  final String time;
  final int inscrits;
  final int total;
  final Color progressColor;

  const _SessionCard({
    required this.title,
    required this.badge,
    required this.badgeColor,
    required this.date,
    required this.time,
    required this.inscrits,
    required this.total,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 12, color: Color(0xFF6B7280)),
              const SizedBox(width: 4),
              Text(
                '$date  ·  $time',
                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text(
                'INSCRITS',
                style: TextStyle(fontSize: 10, color: Color(0xFF9CA3AF)),
              ),
              const Spacer(),
              Text(
                '$inscrits / $total',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: inscrits / total,
              minHeight: 6,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  const _BottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    const items = [
      {'icon': Icons.home_outlined, 'label': 'Accueil'},
      {'icon': Icons.book_outlined, 'label': 'Formations'},
      {'icon': Icons.person_outline, 'label': 'Paramètres'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final selected = i == currentIndex;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    items[i]['icon'] as IconData,
                    color: selected
                        ? const Color(0xFF3B5BDB)
                        : const Color(0xFF9CA3AF),
                    size: 24,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    items[i]['label'] as String,
                    style: TextStyle(
                      fontSize: 11,
                      color: selected
                          ? const Color(0xFF3B5BDB)
                          : const Color(0xFF9CA3AF),
                      fontWeight:
                      selected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}