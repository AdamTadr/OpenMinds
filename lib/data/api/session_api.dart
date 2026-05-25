import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/data/user.dart';

class SessionApi {
  /// Récupère les données brutes (formations + sessions) depuis le PHP
  static Future<Map<String, dynamic>> getRawSessionData() async {
    final token = await User.getToken();
    if (token == null) return {"success": false, "message": "Token manquant"};

    try {
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/get_sessions.php"),
        body: {'token': token},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      print("Erreur API Session : $e");
    }
    return {"success": false, "message": "Erreur de connexion"};
  }

  /// Récupère et catégorise les sessions (Aujourd'hui, À venir, Terminé)
  static Future<Map<String, List<SessionData>>> getSessions() async {
    final data = await getRawSessionData();

    if (data['success'] == true && data['sessions'] != null) {
      final List rawSessions = data['sessions'] as List;
      
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      List<SessionData> todayList = [];
      List<SessionData> upcomingList = [];
      List<SessionData> finishedList = [];

      for (var jsonMap in rawSessions) {
        final session = SessionData.fromJson(jsonMap);
        
        // On récupère la date brute de début pour le tri
        DateTime sDate;
        try {
          sDate = DateTime.parse(jsonMap['beginingDate']);
        } catch (e) {
          sDate = now;
        }
        final sDay = DateTime(sDate.year, sDate.month, sDate.day);

        if (sDay.isAtSameMomentAs(today)) {
          todayList.add(session);
        } else if (sDay.isAfter(today)) {
          upcomingList.add(session);
        } else {
          finishedList.add(session);
        }
      }

      return {
        'today': todayList,
        'upcoming': upcomingList,
        'finished': finishedList,
      };
    }

    return {'today': [], 'upcoming': [], 'finished': []};
  }
}
