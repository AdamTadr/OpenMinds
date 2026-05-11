import 'package:flutter/material.dart';
import 'package:open_minds/data/models/stat_formation_data.dart';
import 'package:open_minds/data/models/app_overview_stat.dart';
import 'package:open_minds/front/items/card/StatCard.dart';
import 'package:open_minds/front/items/list/FormationRankItem.dart';
import 'package:open_minds/front/items/navigation/BottomNav.dart';
import 'package:open_minds/front/items/card/AppOverviewCard.dart';

class StatistiquesPage extends StatelessWidget {
  const StatistiquesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final formations = [
      StatFormationData(title: 'Accueil des bénévoles', count: 950, max: 950),
      StatFormationData(title: "Le rôle de l'accompagnant", count: 720, max: 950),
      StatFormationData(title: 'Gestion des conflits', count: 450, max: 950),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5FA),
        elevation: 0,
        title: const Text(
          'Statistiques',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.w800,
            fontSize: 26,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Données globales de l'app",
              style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 20),

            // Section VUE D'ENSEMBLE
            const Text(
              "VUE D'ENSEMBLE",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF9CA3AF),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 12),

            // Row 1: Inscrits + Formations validées
            Row(
              children: const [
                Expanded(
                  child: StatCard(
                    icon: Icons.group_outlined,
                    iconColor: Color(0xFF3B5BDB),
                    value: '1 240',
                    label: 'INSCRITS AU TOTAL',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    icon: Icons.check_circle_outline,
                    iconColor: Color(0xFF10B981),
                    value: '850',
                    valueColor: Color(0xFF10B981),
                    label: 'FORMATIONS VALIDÉES',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Row 2: Apprentissage en cours
            AppOverviewCard(
              stat: AppOverviewStat(
                label: 'APPRENTISSAGE EN COURS',
                value: '390',
                percentage: '~31% du total',
                icon: Icons.access_time_outlined,
                color: const Color(0xFFF59E0B),
              ),
            ),

            const SizedBox(height: 24),

            // Section FORMATIONS LES PLUS SUIVIES
            const Text(
              'FORMATIONS LES PLUS SUIVIES',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF9CA3AF),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 12),

            Container(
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
                children: List.generate(formations.length, (i) {
                  final f = formations[i];
                  return FormationRankItem(
                    rank: i + 1,
                    title: f.title,
                    count: f.count,
                    max: f.max,
                    isLast: i == formations.length - 1,
                  );
                }),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: 1,
        items: const [
          {'icon': Icons.home_outlined, 'label': 'Accueil'},
          {'icon': Icons.bar_chart_outlined, 'label': 'Stats'},
          {'icon': Icons.book_outlined, 'label': 'Cours'},
          {'icon': Icons.group_outlined, 'label': 'Sessions'},
          {'icon': Icons.person_outline, 'label': 'Profil'},
        ],
      ),
    );
  }
}
