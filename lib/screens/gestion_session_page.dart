import 'package:flutter/material.dart';
import 'package:open_minds/data/models/participant_data.dart';
import 'package:open_minds/front/items/list/ParticipantTile.dart';
import 'package:open_minds/front/items/card/SessionSummaryCard.dart';
import 'package:open_minds/front/items/form/SearchField.dart';

class GestionSessionPage extends StatelessWidget {
  const GestionSessionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final participants = [
      const ParticipantData(name: 'Alice Dupont', role: 'Bénévole', status: ParticipantStatus.present),
      const ParticipantData(name: 'Marc Leblanc', role: 'Bénévole', status: ParticipantStatus.en_attente),
      const ParticipantData(name: 'Sophie Martin', role: 'Animateur', status: ParticipantStatus.present),
      const ParticipantData(name: 'Marc Leblanc', role: 'Bénévole', status: ParticipantStatus.en_attente),
      const ParticipantData(name: 'Marc Leblanc', role: 'Bénévole', status: ParticipantStatus.en_ligne),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF3B5BDB)),
        title: const Text(
          'Gestion de session',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SessionSummaryCard(
            title: 'Accueil des bénévoles',
            dateInfo: "Aujourd'hui · 14h00 – 16h00",
            inscrits: 15,
            total: 18,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SearchField(hintText: 'Rechercher un participant...'),
          ),

          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'Liste d\'appel',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color(0xFF1A1A2E),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: participants.length,
              itemBuilder: (context, index) {
                return ParticipantTile(participant: participants[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
