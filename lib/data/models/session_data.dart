import 'package:flutter/material.dart';

class SessionData {
  final String title;
  final String date;
  final String time;
  final int inscrits;
  final int total;
  final bool isOnline;
  
  // Champs calculés pour l'UI
  final String badge;
  final Color badgeColor;
  final Color progressColor;

  const SessionData({
    required this.title,
    required this.date,
    required this.time,
    required this.inscrits,
    required this.total,
    required this.isOnline,
    required this.badge,
    required this.badgeColor,
    required this.progressColor,
  });

  factory SessionData.fromJson(Map<String, dynamic> json) {
    // Parsing de la date
    DateTime? beginDate;
    try {
      beginDate = DateTime.parse(json['beginingDate']);
    } catch (e) {
      beginDate = DateTime.now();
    }

    final DateTime now = DateTime.now();
    final bool isToday = beginDate.year == now.year && 
                         beginDate.month == now.month && 
                         beginDate.day == now.day;
    
    // Calcul du badge
    String badge = isToday ? "AUJOURD'HUI" : "${beginDate.day.toString().padLeft(2, '0')}/${beginDate.month.toString().padLeft(2, '0')}";
    Color badgeColor = isToday ? const Color(0xFF10B981) : const Color(0xFF6B7280);
    
    // Formatage de l'heure (HH:mm)
    String start = json['startTime']?.toString().substring(0, 5) ?? '00:00';
    String end = json['endTime']?.toString().substring(0, 5) ?? '00:00';
    String timeRange = "$start – $end";

    return SessionData(
      title: json['title'] ?? '',
      date: "${beginDate.day.toString().padLeft(2, '0')}/${beginDate.month.toString().padLeft(2, '0')}/${beginDate.year}",
      time: timeRange,
      inscrits: int.tryParse(json['inscrits'].toString()) ?? 0,
      total: int.tryParse(json['maxPlaces'].toString()) ?? 0,
      isOnline: json['isOnline'] == 1 || json['isOnline'] == true,
      badge: badge,
      badgeColor: badgeColor,
      progressColor: const Color(0xFF3B5BDB),
    );
  }
}
