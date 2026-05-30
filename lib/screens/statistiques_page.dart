import 'package:flutter/material.dart';
import '../data/controller/StatsController.dart';
import '../front/items/card/StatCard.dart';
import '../front/items/card/AppOverviewCard.dart';
import '../front/items/list/FormationRankItem.dart';
import '../front/items/navigation/BottomNav.dart';
import '../data/models/app_overview_stat.dart';
import '../color/AppColors.dart';

class StatistiquesPage extends StatefulWidget {
  const StatistiquesPage({super.key});

  @override
  State<StatistiquesPage> createState() => _StatistiquesPageState();
}

class _StatistiquesPageState extends State<StatistiquesPage> {
  final StatsController _controller = StatsController();

  @override
  void initState() {
    super.initState();
    _controller.loadStats();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          if (_controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Statistiques',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w800,
                      fontSize: 32,
                    ),
                  ),
                  const Text(
                    "Données globales de l'app",
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Section VUE D'ENSEMBLE
                  _buildSectionHeader("VUE D'ENSEMBLE"),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          icon: Icons.group_outlined,
                          iconColor: AppColors.primary,
                          value: _controller.totalInscrits,
                          label: 'INSCRITS AU TOTAL',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: StatCard(
                          icon: Icons.check_circle_outline,
                          iconColor: AppColors.success,
                          value: _controller.formationsValidees,
                          valueColor: AppColors.success,
                          label: 'FORMATIONS VALIDÉES',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  AppOverviewCard(
                    stat: AppOverviewStat(
                      label: 'APPRENTISSAGE EN COURS',
                      value: _controller.apprentissageEnCours,
                      percentage: _controller.pourcentageEnCours,
                      icon: Icons.access_time_outlined,
                      color: AppColors.warning,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Section FORMATIONS LES PLUS SUIVIES
                  _buildSectionHeader('FORMATIONS LES PLUS SUIVIES'),
                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: List.generate(_controller.topFormations.length, (i) {
                        final f = _controller.topFormations[i];
                        return FormationRankItem(
                          rank: i + 1,
                          title: f.title,
                          count: f.count,
                          max: f.max,
                          isLast: i == _controller.topFormations.length - 1,
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          );
        },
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

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: AppColors.textHint,
        letterSpacing: 1.2,
      ),
    );
  }
}
