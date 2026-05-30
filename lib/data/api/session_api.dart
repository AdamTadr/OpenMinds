import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/data/models/session_call_participant.dart';
import 'package:open_minds/data/models/user.dart';

class SessionApi {
  static Future<Map<String, dynamic>> getRawSessionData() async {
    final token = await User.getToken();
    
    if (User.currentUser == null) {
      print("⏳ [SESSION API] User.currentUser est null, attente...");
      await Future.delayed(const Duration(milliseconds: 100));
    }
    
    final user = User.currentUser;
    final url = "${Config.baseUrl}/get_session_data.php";

    final Map<String, String> body = {
      'token': token ?? '',
      'id': user?.id.toString() ?? '',
      'id_user': user?.id.toString() ?? '',
      'id_group': user?.idGroup?.toString() ?? '',
      'id_Group': user?.idGroup?.toString() ?? '',
      if (user?.isAdmin ?? false) 'all': '1',
    };

    print("📡 [SESSION API] getRawSessionData() -> Appel: $url");
    print("📡 [SESSION API] Body: $body");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      print("❌ [DEBUG SESSION] EXCEPTION : $e");
    }
    return {"success": false, "message": "Erreur de connexion"};
  }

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
        try {
          final session = SessionData.fromJson(jsonMap);
          DateTime sDate = DateTime.parse(jsonMap['beginingDate']);
          final sDay = DateTime(sDate.year, sDate.month, sDate.day);

          if (sDay.isAtSameMomentAs(today)) {
            todayList.add(session);
          } else if (sDay.isAfter(today)) {
            upcomingList.add(session);
          } else {
            finishedList.add(session);
          }
        } catch (e) {}
      }
      return {'today': todayList, 'upcoming': upcomingList, 'finished': finishedList};
    }
    return {'today': [], 'upcoming': [], 'finished': []};
  }

  /// Récupère les sessions gérées (Formateur = les siennes, Admin = toutes)
  static Future<Map<String, List<SessionData>>> getManagedSessions() async {
    final token = await User.getToken();

    if (User.currentUser == null) {
      await Future.delayed(const Duration(milliseconds: 100));
    }

    final user = User.currentUser;
    final url = "${Config.baseUrl}/get_managed_sessions.php";

    final Map<String, String> body = {
      'token': token ?? '',
      'id': user?.id.toString() ?? '',
      'id_user': user?.id.toString() ?? '',
      'id_group': user?.idGroup?.toString() ?? '',
      'id_Group': user?.idGroup?.toString() ?? '',
      if (user?.isAdmin ?? false) 'all': '1',
    };

    print("📡 [SESSION API] getManagedSessions() -> Appel: $url");
    print("📡 [SESSION API] Body: $body");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded['success'] == true) {
          final List rawSessions = decoded['sessions'] as List;
          final now = DateTime.now();
          final today = DateTime(now.year, now.month, now.day);

          List<SessionData> todayList = [];
          List<SessionData> upcomingList = [];
          List<SessionData> finishedList = [];

          for (var jsonMap in rawSessions) {
            try {
              final session = SessionData.fromJson(jsonMap);
              DateTime sDate = DateTime.parse(jsonMap['beginingDate']);
              final sDay = DateTime(sDate.year, sDate.month, sDate.day);

              if (sDay.isAtSameMomentAs(today)) {
                todayList.add(session);
              } else if (sDay.isAfter(today)) {
                upcomingList.add(session);
              } else {
                finishedList.add(session);
              }
            } catch (e) {}
          }
          return {'today': todayList, 'upcoming': upcomingList, 'finished': finishedList};
        }
      }
    } catch (e) {
      print("🚨 Erreur getManagedSessions : $e");
    }
    return {'today': [], 'upcoming': [], 'finished': []};
  }

  static Future<List<SessionCallParticipant>> getSessionParticipants(String sessionId) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/get_session_participants.php";

    try {
      final response = await http.post(Uri.parse(url), body: {
        'token': token ?? '',
        'id_session': sessionId,
      });

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded['success'] == true) {
          final List list = decoded['participants'] as List;
          return list.map((p) => SessionCallParticipant.fromJson(p)).toList();
        }
      }
    } catch (e) {
      print("🚨 Erreur getSessionParticipants : $e");
    }
    return [];
  }

  static Future<bool> signPresence(String idSession) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/sign_presence.php";
    try {
      final response = await http.post(Uri.parse(url), body: {
        'token': token ?? '',
        'id_session': idSession,
        'note': 'signed',
      });
      return json.decode(response.body)['success'] == true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> updatePresenceStatus({
    required String idSession,
    required int idUser,
    required String status,
    String? note,
  }) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/update_presence_status.php";

    try {
      final response = await http.post(Uri.parse(url), body: {
        'token': token ?? '',
        'id_session': idSession,
        'id_user': idUser.toString(),
        'status': status,
        'note': note ?? '',
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['success'] == true;
      }
    } catch (e) {
      print("🚨 Erreur updatePresenceStatus : $e");
    }
    return false;
  }
}
