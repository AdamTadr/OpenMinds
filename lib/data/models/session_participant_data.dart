import 'package:flutter/material.dart';

enum SessionTimeStatus { notStarted, inProgress, finished }

class SessionParticipantData {
  final String id;
  final int courseId;
  final String title;
  final String beginingDate;
  final String endDate;
  final String startTime;
  final String endTime;
  final String place;
  final bool isOnline;
  final int inscrits;
  final int maxPlaces;

  /// Calcule le statut temporel (Gris, Vert, Rouge) avec logs de debug ultra-détaillés
  SessionTimeStatus get timeStatus {
    try {
      final now = DateTime.now();

      // Nettoyage des chaînes pour éviter les erreurs de parsing
      final bDate = beginingDate.split(' ').first.trim();
      final eDate = endDate.split(' ').first.trim();

      if (bDate.isEmpty || eDate.isEmpty) {
        debugPrint("⚠️ [PARTICIPANT MODEL] Date manquante pour $title");
        return SessionTimeStatus.notStarted;
      }

      String sTime = startTime.trim();
      if (sTime.length == 5) sTime += ":00";
      else if (sTime.length > 8) sTime = sTime.substring(0, 8);

      String eTime = endTime.trim();
      if (eTime.length == 5) eTime += ":00";
      else if (eTime.length > 8) eTime = eTime.substring(0, 8);

      final startDateTime = DateTime.parse("${bDate} ${sTime}");
      final endDateTime = DateTime.parse("${eDate} ${eTime}");

      // LOGS DE DEBUG
      debugPrint("------------------------------------------");
      debugPrint("🔍 [PARTICIPANT STATUS CHECK] : $title (CourseID: $courseId)");
      debugPrint("   ⏰ MAINTENANT : $now");
      debugPrint("   🛫 DÉBUT      : $startDateTime");
      debugPrint("   🏁 FIN        : $endDateTime");

      if (now.isBefore(startDateTime)) {
        debugPrint("   👉 STATUT    : PAS ENCORE COMMENCÉ (Gris)");
        return SessionTimeStatus.notStarted;
      }
      if (now.isAfter(endDateTime)) {
        debugPrint("   👉 STATUT    : TERMINÉ (Rouge)");
        return SessionTimeStatus.finished;
      }
      debugPrint("   👉 STATUT    : EN COURS (Vert)");
      return SessionTimeStatus.inProgress;
    } catch (e) {
      debugPrint("💥 [PARTICIPANT ERROR] $title : $e");
      return SessionTimeStatus.notStarted;
    }
  }

  Color get statusColor {
    switch (timeStatus) {
      case SessionTimeStatus.notStarted:
        return const Color(0xFF9CA3AF);
      case SessionTimeStatus.inProgress:
        return const Color(0xFF10B981);
      case SessionTimeStatus.finished:
        return const Color(0xFFEF4444);
    }
  }

  const SessionParticipantData({
    required this.id,
    required this.courseId,
    required this.title,
    required this.beginingDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.place,
    required this.isOnline,
    required this.inscrits,
    required this.maxPlaces,
  });

  factory SessionParticipantData.fromJson(Map<String, dynamic> json) {
    debugPrint("📥 [PARTICIPANT JSON] Parsing: ${json['title'] ?? json['name']}");

    // RÉCUPÉRATION ROBUSTE DE L'ID DE FORMATION (clé changeante en PHP/SQL)
    final dynamic rawCourseId = json['id_Course'] ?? json['id_course'] ?? json['course_id'] ?? json['idCourse'] ?? json['id_formation'];
    final int parsedCourseId = int.tryParse(rawCourseId?.toString() ?? '') ?? 0;

    if (parsedCourseId == 0) {
      debugPrint("⚠️ [WARNING] ParticipantData: courseId est 0 ! Clés dispos: ${json.keys.toList()}");
    }

    final rawIsOnline = json['isOnline'];
    bool parsedIsOnline = (rawIsOnline.toString() == '1' || rawIsOnline.toString().toLowerCase() == 'true');

    return SessionParticipantData(
      id:           json['id']?.toString() ?? '',
      courseId:     parsedCourseId,
      title:        json['title'] ?? json['name'] ?? '',
      beginingDate: json['beginingDate'] ?? '',
      endDate:      json['endDate'] ?? '',
      startTime:    json['startTime'] ?? '00:00:00',
      endTime:      json['endTime'] ?? '00:00:00',
      place:        json['place'] ?? '',
      isOnline:     parsedIsOnline,
      inscrits:     int.tryParse(json['inscrits']?.toString() ?? '0') ?? 0,
      maxPlaces:    int.tryParse(json['maxPlaces']?.toString() ?? '0') ?? 0,
    );
  }
}
