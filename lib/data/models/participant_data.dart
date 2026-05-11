enum ParticipantStatus { present, en_attente, en_ligne, absent }

class ParticipantData {
  final String name;
  final String role;
  final ParticipantStatus status;

  const ParticipantData({
    required this.name,
    required this.role,
    required this.status,
  });
}
