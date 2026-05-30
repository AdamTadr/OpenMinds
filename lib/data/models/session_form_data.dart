import 'package:open_minds/data/models/formateur_data.dart';

/// Modèle local utilisé uniquement dans le formulaire (avant envoi à l'API).
/// Correspond à la table Session de la BD.
class SessionFormData {
  DateTime beginingDate;
  DateTime endDate;
  String startTime;
  String endTime;
  bool isOnline;
  String place;
  int maxPlaces;
  List<FormateurData> formateursAssignes;

  SessionFormData({
    DateTime? beginingDate,
    DateTime? endDate,
    this.startTime = '09:00',
    this.endTime = '12:00',
    this.isOnline = false,
    this.place = '',
    this.maxPlaces = 20,
    List<FormateurData>? formateursAssignes,
  })  : beginingDate = beginingDate ?? DateTime.now(),
        endDate = endDate ?? DateTime.now(),
        formateursAssignes = formateursAssignes ?? [];

  /// Génère un ID de session au format "COURSE_{idCourse}_SESSION_{index}"
  String generateId(int idCourse, int index) =>
      'COURSE_${idCourse}_SESSION_$index';

  Map<String, dynamic> toJson(int idCourse, int index) => {
    'id': generateId(idCourse, index),
    'beginingDate':
    '${beginingDate.year}-${beginingDate.month.toString().padLeft(2, '0')}-${beginingDate.day.toString().padLeft(2, '0')}',
    'endDate':
    '${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}',
    'startTime': '$startTime:00',
    'endTime': '$endTime:00',
    'place': place,
    'isOnline': isOnline ? 1 : 0,
    'isOpen': 0,
    'maxPlaces': maxPlaces,
    'id_Course': idCourse,
  };
}