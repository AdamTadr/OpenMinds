import 'package:flutter/material.dart';

class SessionData {
  final String title;
  final String badge;
  final Color badgeColor;
  final String date;
  final String time;
  final int inscrits;
  final int total;
  final Color progressColor;

  const SessionData({
    required this.title,
    required this.badge,
    required this.badgeColor,
    required this.date,
    required this.time,
    required this.inscrits,
    required this.total,
    required this.progressColor,
  });
}
