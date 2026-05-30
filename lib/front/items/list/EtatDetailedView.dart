import 'package:flutter/material.dart';
import 'package:open_minds/data/api/formation_service.dart';
import 'package:open_minds/data/controller/EtatFormationsController.dart';
import 'package:open_minds/data/models/session_participant_data.dart';
import 'package:open_minds/front/items/card/FormationCard.dart';
import 'package:open_minds/front/items/card/SessionParticipantCard.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/items/common/EmptyState.dart';
import 'package:open_minds/front/screens/session_detail_screen.dart';
import 'package:open_minds/front/screens/formation_view_screen.dart';

class EtatDetailedView extends StatelessWidget {
  final String? viewingAllType;
  final EtatFormationsController controller;
  final VoidCallback onBack;

  const EtatDetailedView({
    super.key,
    required this.viewingAllType,
    required this.controller,
    required this.onBack,
  });

  String _formatTime(String time) {
    if (time.isEmpty) return "00:00";
    return time.length >= 5 ? time.substring(0, 5) : time;
  }

  @override
  Widget build(BuildContext context) {
    final bool isFormations = viewingAllType == 'formations';
    final String title = isFormations ? 'Mes Formations' : 'Mes Sessions';
    final bool isEmpty = isFormations ? controller.formations.isEmpty : controller.sessions.isEmpty;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BackHeader(
            title: title,
            onBack: onBack,
          ),
          const SizedBox(height: 30),
          if (isEmpty)
            EmptyState(
              icon: isFormations ? Icons.school_outlined : Icons.event_available_outlined,
              message: isFormations ? 'Aucune formation disponible' : 'Aucune session prévue',
            )
          else if (isFormations)
            ...controller.formations.map((f) => FormationCard(
              title: f.title,
              description: f.description,
              status: f.status,
              onTap: () async {
                print("🖱️ [UI CLICK] Clic on formation (Vue Détaillée) : ${f.title} (ID: ${f.id})");
                final sections = await FormationService.getSections(f.id);
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormationViewScreen(
                        formation: f,
                        sections: sections,
                        initialIndex: 0,
                      ),
                    ),
                  );
                }
              },
            ))
          else
            ...controller.sessions.map((SessionParticipantData s) => SessionParticipantCard(
              session: s,
              onTap: () {
                print("🖱️ [UI CLICK] Clic on session (Vue Détaillée) : ${s.title}");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SessionDetailScreen(
                      sessionId: s.id,
                      courseId: s.courseId,
                      title: s.title,
                      date: s.beginingDate,
                      time: "${_formatTime(s.startTime)} - ${_formatTime(s.endTime)}",
                      rawBeginDate: s.beginingDate,
                      rawEndDate: s.endDate,
                      rawStartTime: s.startTime,
                      rawEndTime: s.endTime,
                      isOnline: s.isOnline,
                      place: s.place,
                    ),
                  ),
                );
              },
            )),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
