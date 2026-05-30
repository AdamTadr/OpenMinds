import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/items/session/SessionIllustration.dart';
import 'package:open_minds/front/items/session/SessionStatusBox.dart';
import 'package:open_minds/front/screens/join_session_screen.dart';

class SessionDetailScreen extends StatelessWidget {
  final String sessionId;
  final int courseId;
  final String title;
  final String date; 
  final String time; 
  final String rawBeginDate; 
  final String rawEndDate;   
  final String rawStartTime; 
  final String rawEndTime;   
  final bool isOnline;
  final String place;

  const SessionDetailScreen({
    super.key,
    required this.sessionId,
    required this.courseId,
    required this.title,
    required this.date,
    required this.time,
    required this.rawBeginDate,
    required this.rawEndDate,
    required this.rawStartTime,
    required this.rawEndTime,
    this.isOnline = true,
    this.place = "",
  });

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();

    DateTime sessionStart;
    DateTime sessionEnd;
    String formattedBeginDate = date;
    String formattedEndDate = "";

    try {
      final dStart = rawBeginDate.split(' ').first;
      final dEnd = rawEndDate.split(' ').first;
      
      sessionStart = DateTime.parse("$dStart $rawStartTime");
      sessionEnd = DateTime.parse("$dEnd $rawEndTime");

      // Formatage homogène DD/MM/YYYY
      final start = DateTime.parse(dStart);
      formattedBeginDate = "${start.day.toString().padLeft(2, '0')}/${start.month.toString().padLeft(2, '0')}/${start.year}";

      final end = DateTime.parse(dEnd);
      formattedEndDate = "${end.day.toString().padLeft(2, '0')}/${end.month.toString().padLeft(2, '0')}/${end.year}";
    } catch (e) {
      sessionStart = now.add(const Duration(days: 365));
      sessionEnd = sessionStart.add(const Duration(hours: 1));
      formattedEndDate = date;
    }

    final bool isPast = now.isAfter(sessionEnd);
    final bool isStarted = now.isAfter(sessionStart);
    final bool canJoin = isStarted && !isPast;

    Color statusColor = const Color(0xFFEA580C);
    Color statusBg = const Color(0xFFFFF7ED);
    String badgeLabel = "À venir";
    String statusLabel = "Session à venir";
    String statusDesc = isOnline 
        ? "La salle virtuelle n'est pas encore ouverte." 
        : "L'événement n'a pas encore commencé.";
    IconData statusIcon = Icons.access_time;

    if (isPast) {
      statusColor = const Color(0xFFEF4444);
      statusBg = const Color(0xFFFEF2F2);
      statusLabel = "Terminée";
      statusDesc = "Cette session est terminée.";
      badgeLabel = "Terminée";
      statusIcon = Icons.check_circle_outline;
    } else if (canJoin) {
      statusColor = const Color(0xFF10B981);
      statusBg = const Color(0xFFECFDF5);
      statusLabel = "C'est le moment !";
      statusDesc = isOnline 
          ? "La salle virtuelle est ouverte." 
          : "La session est en cours.";
      badgeLabel = "En cours";
      statusIcon = Icons.circle;
    } else {
      statusColor = Colors.grey;
      statusBg = const Color(0xFFF3F4F6);
      badgeLabel = "À venir";
    }

    String buttonText = "À venir";
    if (isPast) {
      buttonText = "Événement terminé";
    } else if (canJoin) {
      buttonText = "Rejoindre la session";
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9F7F5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: BackHeader(
                title: "Détails de la session",
                onBack: () => Navigator.pop(context),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    SessionIllustration(badgeLabel: badgeLabel, badgeColor: statusColor),
                    const SizedBox(height: 40),
                    Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
                    const SizedBox(height: 16),
                    Text(
                      isOnline 
                        ? "Cette session en ligne se termine par un quiz d'évaluation final. Une seule tentative autorisée."
                        : "Veuillez confirmer votre présence une fois sur place pour valider votre participation.",
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, color: Color(0xFF6B7280), height: 1.5, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 40),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 8))]),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.calendar_today_outlined, color: Color(0xFF3B5BDB), size: 22)),
                              const SizedBox(width: 16),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                const Text("DÉBUT", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF9CA3AF), letterSpacing: 0.5)),
                                Text(formattedBeginDate, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
                              ])),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                const Text("FIN", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF9CA3AF), letterSpacing: 0.5)),
                                Text(formattedEndDate, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
                              ])),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.calendar_today_outlined, color: Color(0xFF3B5BDB), size: 22)),
                              const SizedBox(width: 16),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                const Text("HORAIRES", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF9CA3AF), letterSpacing: 0.5)),
                                Text(time, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
                              ])),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(12)),
                                child: Icon(isOnline ? Icons.videocam_outlined : Icons.location_on_outlined, color: const Color(0xFF3B5BDB), size: 22)
                              ),
                              const SizedBox(width: 16),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text("FORMAT", style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF9CA3AF), letterSpacing: 0.5)),
                                Text(isOnline ? "En ligne" : (place.isNotEmpty ? place : "Paris 8ème arrondissement"), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue)),
                              ])),
                            ],
                          ),
                          const SizedBox(height: 24),
                          SessionStatusBox(
                            title: statusLabel,
                            subtitle: statusDesc,
                            color: statusColor,
                            backgroundColor: statusBg,
                            icon: statusIcon,
                            isSmallIcon: canJoin,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: primary_button(
                text: buttonText,
                color: canJoin ? const Color(0xFF3B5BDB) : const Color(0xFF9CA3AF),
                onPressed: () {
                  if (canJoin) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => JoinSessionScreen(
                          sessionId: sessionId,
                          courseId: courseId,
                          courseTitle: title,
                          date: formattedBeginDate,
                          isOnline: isOnline,
                        ),
                      ),
                    );
                  } else {
                    String msg = isPast ? "Cette session est déjà terminée." : "La session n'est pas encore ouverte.";
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(msg)),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
