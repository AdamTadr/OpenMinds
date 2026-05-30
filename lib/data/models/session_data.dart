import 'package:flutter/material.dart';

enum SessionStatus { notStarted, inProgress, finished }

class SessionData {
  final String id;
  final int courseId;
  final String title;
  final String date;
  final String time;
  final int inscrits;
  final int total;
  final bool isOnline;
  final String place;

  // Champs "raw" pour les calculs de temps précis
  final String rawBeginDate;
  final String rawEndDate;
  final String rawStartTime;
  final String rawEndTime;
  
  // Champs calculés pour l'UI
  final String badge;
  final Color badgeColor;
  final Color progressColor;

  const SessionData({
    required this.id,
    required this.courseId,
    required this.title,
    required this.date,
    required this.time,
    required this.inscrits,
    required this.total,
    required this.isOnline,
    required this.place,
    required this.rawBeginDate,
    required this.rawEndDate,
    required this.rawStartTime,
    required this.rawEndTime,
    required this.badge,
    required this.badgeColor,
    required this.progressColor,
  });

  // Getter 'status' pour MesSessionsPage et SessionCard
  SessionStatus get status {
    final now = DateTime.now();
    try {
      final dStart = rawBeginDate.split(' ').first.trim();
      final dEnd = rawEndDate.split(' ').first.trim();
      final start = DateTime.parse("$dStart $rawStartTime");
      final end = DateTime.parse("$dEnd $rawEndTime");

      if (now.isBefore(start)) return SessionStatus.notStarted;
      if (now.isAfter(end)) return SessionStatus.finished;
      return SessionStatus.inProgress;
    } catch (e) {
      return SessionStatus.notStarted;
    }
  }

  // Getter 'statusColor' pour SessionCard
  Color get statusColor {
    switch (status) {
      case SessionStatus.notStarted: return const Color(0xFF9CA3AF); 
      case SessionStatus.inProgress: return const Color(0xFF10B981); 
      case SessionStatus.finished:   return const Color(0xFFEF4444); 
    }
  }

  // Getter 'formattedEndDate' pour SessionCard
  String get formattedEndDate {
    try {
      final end = DateTime.parse(rawEndDate.split(' ').first);
      return "${end.day.toString().padLeft(2, '0')}/${end.month.toString().padLeft(2, '0')}/${end.year}";
    } catch (e) {
      return date;
    }
  }

  factory SessionData.fromJson(Map<String, dynamic> json) {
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
    
    String badge = isToday ? "AUJOURD'HUI" : "${beginDate.day.toString().padLeft(2, '0')}/${beginDate.month.toString().padLeft(2, '0')}";
    Color badgeColor = isToday ? const Color(0xFF10B981) : const Color(0xFF6B7280);
    
    String start = json['startTime']?.toString().substring(0, 5) ?? '00:00';
    String end = json['endTime']?.toString().substring(0, 5) ?? '00:00';
    String timeRange = "$start – $end";

    final rawIsOnline = json['isOnline'];
    bool parsedIsOnline = (rawIsOnline.toString() == '1' || rawIsOnline.toString().toLowerCase() == 'true');

    final dynamic rawCourseId = json['id_Course'] ?? json['id_course'];
    final int parsedCourseId = int.tryParse(rawCourseId.toString()) ?? 0;

    return SessionData(
      id: json['id']?.toString() ?? '',
      courseId: parsedCourseId,
      title: json['title'] ?? '',
      date: "${beginDate.day.toString().padLeft(2, '0')}/${beginDate.month.toString().padLeft(2, '0')}/${beginDate.year}",
      time: timeRange,
      inscrits: int.tryParse(json['inscrits'].toString()) ?? 0,
      total: int.tryParse(json['maxPlaces'].toString()) ?? 0,
      isOnline: parsedIsOnline,
      place: json['place']?.toString() ?? '',
      rawBeginDate: json['beginingDate'] ?? '',
      rawEndDate: json['endDate'] ?? '',
      rawStartTime: json['startTime'] ?? '00:00:00',
      rawEndTime: json['endTime'] ?? '00:00:00',
      badge: badge,
      badgeColor: badgeColor,
      progressColor: const Color(0xFF3B5BDB),
    );
  }
}
