import 'package:open_minds/data/models/participant_data.dart';

class GestionSessionController {
  final List<ParticipantData> participants = [
    const ParticipantData(name: 'Alice Dupont', role: 'Bénévole', status: ParticipantStatus.present),
    const ParticipantData(name: 'Marc Leblanc', role: 'Bénévole', status: ParticipantStatus.en_attente),
    const ParticipantData(name: 'Sophie Martin', role: 'Formateur', status: ParticipantStatus.present),
    const ParticipantData(name: 'Lucie Bernard', role: 'Bénévole', status: ParticipantStatus.en_attente),
    const ParticipantData(name: 'Thomas Petit', role: 'Bénévole', status: ParticipantStatus.en_ligne),
  ];
}
