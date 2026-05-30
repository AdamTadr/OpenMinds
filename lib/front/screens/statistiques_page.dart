import 'package:flutter/material.dart';
import 'package:open_minds/data/controller/StatistiquesController.dart';
import 'package:open_minds/front/items/card/StatCard.dart';
import 'package:open_minds/front/items/list/FormationRankItem.dart';
import 'package:open_minds/front/items/card/AppOverviewCard.dart';

class StatistiquesPage extends StatefulWidget {
  const StatistiquesPage({super.key});

  @override
  State<StatistiquesPage> createState() => _StatistiquesPageState();
}

class _StatistiquesPageState extends State<StatistiquesPage> {
  final StatistiquesController _controller = StatistiquesController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // On utilise addPostFrameCallback pour s'assurer que le chargement 
    // commence après que le widget soit prêt et que le système de navigation soit stable.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    debugPrint("📊 [STATS] Début du chargement des statistiques...");
    setState(() => _isLoading = true);
    
    try {
      await _controller.fetchStats();
      debugPrint("✅ [STATS] Données récupérées avec succès.");
    } catch (e) {
      debugPrint("❌ [STATS] Erreur lors du chargement : $e");
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _loadData,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Statistiques',
                        style: TextStyle(
                          color: Color(0xFF1A3B5D),
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Données globales de l'application.",
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 48),

                      const Text(
                        "VUE D'ENSEMBLE",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF9CA3AF),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),

                      if (_controller.overviewStats.length >= 2)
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

                      if (_controller.apprentissageEnCours != null)
                        AppOverviewCard(stat: _controller.apprentissageEnCours!),

                      const SizedBox(height: 32),

                      const Text(
                        'FORMATIONS LES PLUS SUIVIES',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF9CA3AF),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),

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
                        child: _controller.formations.isEmpty
                            ? const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(24.0),
                                  child: Text(
                                    "Aucune donnée disponible",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              )
                            : Column(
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
              ),
      ),
    );
  }
}
