enum SessionStatus { incomplet, complete }

class SessionParticipantData {
  final String id;
  final String title;
  final String beginingDate;
  final String endDate;
  final String startTime;
  final String endTime;
  final String place;
  final bool isOnline;
  final int inscrits;
  final int maxPlaces;

  SessionStatus get status =>
      inscrits >= maxPlaces ? SessionStatus.complete : SessionStatus.incomplet;

  const SessionParticipantData({
    required this.id,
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
    return SessionParticipantData(
      id:           json['id']           ?? '',
      title:        json['title']        ?? '',
      beginingDate: json['beginingDate'] ?? '',
      endDate:      json['endDate']      ?? '',
      startTime:    json['startTime']    ?? '',
      endTime:      json['endTime']      ?? '',
      place:        json['place']        ?? '',
      isOnline:     json['isOnline'] == 1 || json['isOnline'] == true,
      inscrits:     int.tryParse(json['inscrits'].toString()) ?? 0,
      maxPlaces:    int.tryParse(json['maxPlaces'].toString()) ?? 0,
    );
  }
}