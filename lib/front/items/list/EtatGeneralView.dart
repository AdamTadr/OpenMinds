import 'package:flutter/material.dart';
import 'package:open_minds/data/api/formation_service.dart';
import 'package:open_minds/data/controller/EtatFormationsController.dart';
import 'package:open_minds/front/items/card/FormationCard.dart';
import 'package:open_minds/front/items/card/SessionParticipantCard.dart';
import 'package:open_minds/front/items/text/EtatHeader.dart';
import 'package:open_minds/front/items/text/SectionHeaderSeeAll.dart';
import 'package:open_minds/front/screens/session_detail_screen.dart';
import 'package:open_minds/front/screens/formation_view_screen.dart';

class EtatGeneralView extends StatelessWidget {
  final EtatFormationsController controller;
  final VoidCallback onSeeAllFormations;
  final VoidCallback onSeeAllSessions;

  const EtatGeneralView({
    super.key,
    required this.controller,
    required this.onSeeAllFormations,
    required this.onSeeAllSessions,
  });

  String _formatTime(String time) {
    if (time.isEmpty) return "00:00";
    return time.length >= 5 ? time.substring(0, 5) : time;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EtatHeader(
            title: 'Où en êtes-vous ?',
            description: 'Reprenez votre apprentissage là où vous l\'avez laissé.',
          ),
          const SizedBox(height: 40),

          SectionHeaderSeeAll(
            title: 'Mes Formations',
            onToutVoir: onSeeAllFormations,
          ),
          const SizedBox(height: 16),
          if (controller.formations.isEmpty)
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: Text('Aucune formation en cours',
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
            )
          else
            ...controller.formations.take(3).map((f) => FormationCard(
              title: f.title,
              description: f.description,
              status: f.status,
              onTap: () async {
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
            )),

          const SizedBox(height: 32),

          SectionHeaderSeeAll(
            title: 'Mes Sessions',
            onToutVoir: onSeeAllSessions,
          ),
          const SizedBox(height: 16),
          if (controller.sessions.isEmpty)
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: Text('Aucune session inscrite',
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
            )
          else
            ...controller.sessions.take(3).map((s) => SessionParticipantCard(
              session: s,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SessionDetailScreen(
                      sessionId: s.id, // <--- Correctement passé ici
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
