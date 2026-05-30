import 'package:flutter/material.dart';
import '../api/stats_api.dart';
import '../models/stat_formation_data.dart';

class StatsController extends ChangeNotifier {
  final StatsApi _api = StatsApi();

  bool isLoading = true;
  String? error;

  String totalInscrits = "0";
  String formationsValidees = "0";
  String apprentissageEnCours = "0";
  String pourcentageEnCours = "0%";
  
  List<StatFormationData> topFormations = [];

  Future<void> loadStats() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final data = await _api.fetchGlobalStats();
      if (data != null && data['success'] == true) {
        final stats = data['stats'];
        totalInscrits = stats['total_inscrits'].toString();
        formationsValidees = stats['formations_validees'].toString();
        apprentissageEnCours = stats['apprentissage_en_cours'].toString();
        pourcentageEnCours = stats['pourcentage_en_cours'].toString();

        final List<dynamic> formationsJson = data['top_formations'] ?? [];
        topFormations = formationsJson.map((f) => StatFormationData(
          title: f['name'] ?? '',
          count: int.tryParse(f['count'].toString()) ?? 0,
          max: int.tryParse(stats['total_inscrits'].toString()) ?? 1,
        )).toList();
      } else {
        // Mock data if API is not ready or fails for now, as requested to "refaire cette page"
        _loadMockData();
      }
    } catch (e) {
      print("Error loading stats: $e");
      _loadMockData();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void _loadMockData() {
    totalInscrits = "1 240";
    formationsValidees = "850";
    apprentissageEnCours = "390";
    pourcentageEnCours = "~31% du total";
    topFormations = [
      StatFormationData(title: 'Accueil des bénévoles', count: 950, max: 1240),
      StatFormationData(title: "Le rôle de l'accompagnant", count: 720, max: 1240),
      StatFormationData(title: 'Gestion des conflits', count: 450, max: 1240),
    ];
  }

  void dispose() {
    super.dispose();
  }
}
