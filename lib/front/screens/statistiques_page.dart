import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/StatistiquesController.dart';
import 'package:open_minds/front/items/card/StatCard.dart';
import 'package:open_minds/front/items/list/FormationRankItem.dart';
import 'package:open_minds/front/items/navigation/BottomNav.dart';
import 'package:open_minds/front/items/card/AppOverviewCard.dart';

class StatistiquesPage extends StatefulWidget {
  const StatistiquesPage({super.key});

  @override
  State<StatistiquesPage> createState() => _StatistiquesPageState();
}

class _StatistiquesPageState extends State<StatistiquesPage> {
  final StatistiquesController _controller = StatistiquesController();

  @override
  Widget build(BuildContext context) {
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

            Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: _controller.overviewStats[0].icon,
                    iconColor: _controller.overviewStats[0].color,
                    value: _controller.overviewStats[0].value,
                    label: _controller.overviewStats[0].label,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    icon: _controller.overviewStats[1].icon,
                    iconColor: _controller.overviewStats[1].color,
                    value: _controller.overviewStats[1].value,
                    valueColor: _controller.overviewStats[1].color,
                    label: _controller.overviewStats[1].label,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            AppOverviewCard(stat: _controller.apprentissageEnCours),

            const SizedBox(height: 24),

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
                children: List.generate(_controller.formations.length, (i) {
                  final f = _controller.formations[i];
                  return FormationRankItem(
                    rank: i + 1,
                    title: f.title,
                    count: f.count,
                    max: f.max,
                    isLast: i == _controller.formations.length - 1,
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
