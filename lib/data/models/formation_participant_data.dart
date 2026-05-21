import 'package:open_minds/front/items/badge/StatusBadge.dart';

class FormationParticipantData {
  final int id;
  final String title;
  final String description;
  final String beginingDate;
  final String endDate;
  final bool validated;

  FormationStatus get status =>
      validated ? FormationStatus.complete : FormationStatus.incomplet;

  const FormationParticipantData({
    required this.id,
    required this.title,
    required this.description,
    required this.beginingDate,
    required this.endDate,
    required this.validated,
  });

  factory FormationParticipantData.fromJson(Map<String, dynamic> json) {
    return FormationParticipantData(
      id:           int.tryParse(json['id'].toString()) ?? 0,
      title:        json['title']        ?? '',
      description:  json['description'] ?? '',
      beginingDate: json['beginingDate'] ?? '',
      endDate:      json['endDate']      ?? '',
      validated:    json['validated'] == 1 || json['validated'] == true,
    );
  }
}