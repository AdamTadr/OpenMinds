import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/stat_formation_data.dart';
import 'package:open_minds/data/models/app_overview_stat.dart';
import 'package:open_minds/data/models/user.dart';

class StatistiquesController {
  List<StatFormationData> formations = [];
  AppOverviewStat? apprentissageEnCours;
  List<AppOverviewStat> overviewStats = [];

  Future<bool> fetchStats() async {
    // 1. Attente prolongée pour s'assurer que l'utilisateur est bien chargé (Auto-login au démarrage)
    int retry = 0;
    while (User.currentUser == null && retry < 25) {
      debugPrint("⏳ [STATS_CONTROLLER] Attente utilisateur (${retry + 1}/25)...");
      await Future.delayed(const Duration(milliseconds: 200));
      retry++;
    }

    final user = User.currentUser;
    if (user == null) {
      debugPrint("🚨 [STATS_CONTROLLER] Erreur : Aucun utilisateur connecté après attente.");
      return false;
    }

    // 2. Attente du groupe. Le PHP nécessite id_Group, donc on attend qu'il soit renseigné.
    if (user.idGroup == null) {
      int groupRetry = 0;
      while (User.currentUser?.idGroup == null && groupRetry < 15) {
        debugPrint("⏳ [STATS_CONTROLLER] Attente idGroup (${groupRetry + 1}/15)...");
        await Future.delayed(const Duration(milliseconds: 200));
        groupRetry++;
      }
    }

    final url = '${Config.baseUrl}/get_app_stats.php';
    final token = await User.getToken() ?? user.token;

    debugPrint("📡 [STATS_CONTROLLER] Appel API : $url");
    debugPrint("👤 [STATS_CONTROLLER] Détails -> ID: ${user.id}, Group: ${user.idGroup}, Role: ${user.role}, Admin: ${user.isAdmin}");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'token': token,
          'id': user.id.toString(),
          'id_group': user.idGroup?.toString() ?? '',
          'id_Group': user.idGroup?.toString() ?? '', 
          if (user.isAdmin) 'all': '1',
        },
      ).timeout(const Duration(seconds: 10));

      debugPrint("📥 [STATS_CONTROLLER] Status : ${response.statusCode}");
      debugPrint("📄 [STATS_CONTROLLER] Body : ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          int totalUsers = data['totalUsers'] ?? 0;
          
          formations.clear();
          overviewStats.clear();

          if (data['topFormations'] != null) {
            formations = (data['topFormations'] as List).map((f) => StatFormationData(
              title: f['title'] ?? 'Inconnu',
              count: int.tryParse(f['count'].toString()) ?? 0,
              max: totalUsers,
            )).toList();
          }

          apprentissageEnCours = AppOverviewStat(
            label: 'APPRENTISSAGE EN COURS',
            value: (data['totalInProgress'] ?? 0).toString(),
            percentage: '~${data['percentageInProgress'] ?? 0}% du groupe',
            icon: Icons.access_time_outlined,
            color: const Color(0xFFF59E0B),
          );

          overviewStats = [
            AppOverviewStat(
              label: 'INSCRITS AU TOTAL',
              value: totalUsers.toString(),
              icon: Icons.group_outlined,
              color: const Color(0xFF3B5BDB),
            ),
            AppOverviewStat(
              label: 'FORMATIONS VALIDÉES',
              value: (data['totalValidated'] ?? 0).toString(),
              icon: Icons.check_circle_outline,
              color: const Color(0xFF10B981),
            ),
          ];
          return true;
        } else {
          debugPrint("⚠️ [STATS_CONTROLLER] API a renvoyé success=false : ${data['message']}");
          return false;
        }
      }
    } catch (e) {
      debugPrint("🚨 [STATS_CONTROLLER] Exception : $e");
    }
    return false;
  }
}
