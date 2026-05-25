import 'package:flutter/material.dart';
import 'package:open_minds/data/models/stat_formation_data.dart';
import 'package:open_minds/data/models/app_overview_stat.dart';

class StatistiquesController {
  final List<StatFormationData> formations = [
    StatFormationData(title: 'Accueil des bénévoles', count: 950, max: 950),
    StatFormationData(title: "Le rôle de l'accompagnant", count: 720, max: 950),
    StatFormationData(title: 'Gestion des conflits', count: 450, max: 950),
  ];

  final AppOverviewStat apprentissageEnCours = AppOverviewStat(
    label: 'APPRENTISSAGE EN COURS',
    value: '390',
    percentage: '~31% du total',
    icon: Icons.access_time_outlined,
    color: const Color(0xFFF59E0B),
  );

  final List<AppOverviewStat> overviewStats = [
    AppOverviewStat(
      label: 'INSCRITS AU TOTAL',
      value: '1 240',
      icon: Icons.group_outlined,
      color: const Color(0xFF3B5BDB),
    ),
    AppOverviewStat(
      label: 'FORMATIONS VALIDÉES',
      value: '850',
      icon: Icons.check_circle_outline,
      color: const Color(0xFF10B981),
    ),
  ];
}
