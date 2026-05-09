import 'package:flutter/material.dart';

class AppOverviewStat {
  final String label;
  final String value;
  final String? percentage;
  final IconData icon;
  final Color color;

  const AppOverviewStat({
    required this.label,
    required this.value,
    this.percentage,
    required this.icon,
    required this.color,
  });
}
