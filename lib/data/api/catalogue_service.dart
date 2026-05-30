import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/data/models/user.dart';

class CatalogueService {
  /// Attend que l'utilisateur soit chargé de manière robuste
  static Future<void> _waitForUser() async {
    int retry = 0;
    while (User.currentUser == null && retry < 15) {
      print("⏳ [CATALOGUE SERVICE] Attente utilisateur (${retry + 1}/15)...");
      await Future.delayed(const Duration(milliseconds: 200));
      retry++;
    }
  }

  /// Récupère le catalogue général.
  static Future<List<CatalogueFormationData>> getCatalogue() async {
    await _waitForUser();
    final user = User.currentUser;
    final token = await User.getToken();
    final url = "${Config.baseUrl}/get_catalogue.php";
    
    final Map<String, String> body = {
      'token': token ?? '',
    };

    // On envoie systématiquement le groupe pour limiter l'accès à celui-ci
    if (user?.idGroup != null) {
      body['id_group'] = user!.idGroup.toString();
      body['id_Group'] = user.idGroup.toString();
    }

    // Flag all pour l'admin : voir toutes les formations DU GROUPE
    if (user?.isAdmin ?? false) {
      body['all'] = '1';
    }
    
    print("📡 [CATALOGUE] Body envoyé: $body");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List? list = (data['formations'] ?? data['sessions']) as List?;
          if (list != null) {
            return list.map((f) => CatalogueFormationData.fromJson(f)).toList();
          }
        }
      }
    } catch (e) {
      print("🚨 [API] getCatalogue() -> Exception: $e");
    }
    return [];
  }

  /// Récupère les formations où l'utilisateur est responsable (au sein de son groupe)
  static Future<List<CatalogueFormationData>> getResponsibleFormations() async {
    await _waitForUser();
    final user = User.currentUser;
    final token = await User.getToken();
    final url = "${Config.baseUrl}/get_responsible_formations.php";

    final Map<String, String> body = {
      'token': token ?? '',
      'id': user?.id.toString() ?? '',
      'id_user': user?.id.toString() ?? '',
      'id_User': user?.id.toString() ?? '',
      'userId': user?.id.toString() ?? '',
      'id_group': user?.idGroup?.toString() ?? '',
      'id_Group': user?.idGroup?.toString() ?? '',
    };
    
    if (user?.isAdmin ?? false) {
      body['all'] = '1';
    }

    print("📡 [RESPONSIBLE] Appel: $url | Body: $body");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: body,
      ).timeout(const Duration(seconds: 10));

      print("📥 [RESPONSIBLE] Réponse brute: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List? list = data['formations'] as List?;
          if (list != null) {
            print("✅ [RESPONSIBLE] ${list.length} formations trouvées.");
            return list.map((f) => CatalogueFormationData.fromJson(f)).toList();
          }
        } else {
          print("⚠️ [RESPONSIBLE] Message backend: ${data['message']}");
        }
      }
    } catch (e) {
      print("🚨 [API] getResponsibleFormations() -> Exception: $e");
    }
    return [];
  }

  /// Récupère le catalogue spécifique à l'utilisateur (inscrit)
  static Future<List<CatalogueFormationData>> getUserCatalogue() async {
    await _waitForUser();
    final user = User.currentUser;
    final token = await User.getToken();
    final url = "${Config.baseUrl}/get_user_catalogue.php";

    final Map<String, String> body = {
      'token': token ?? '',
    };

    if (user?.idGroup != null) {
      body['id_group'] = user!.idGroup.toString();
      body['id_Group'] = user.idGroup.toString();
    }

    try {
      final response = await http.post(
        Uri.parse(url),
        body: body,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List? list = (data['formations'] ?? data['sessions']) as List?;
          if (list != null) {
            return list.map((f) => CatalogueFormationData.fromJson(f)).toList();
          }
        }
      }
    } catch (e) {
      print("🚨 [API] getUserCatalogue() -> Exception: $e");
    }
    return [];
  }

  static Future<List<SessionData>> getSessionsForCourse(int courseId) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/get_course_sessions.php";
    
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'token': token ?? '',
          'id_Course': courseId.toString(),
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List? list = data['sessions'] as List?;
          if (list != null) {
            return list.map((s) => SessionData.fromJson(s)).toList();
          }
        }
      }
    } catch (e) {
      print("🚨 [EXCEPTION] getSessionsForCourse: $e");
    }
    return [];
  }

  static Future<bool> sInscrire(String sessionId) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/register_to_session.php";
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'token': token ?? '',
          'id_Session': sessionId,
        },
      ).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['success'] == true;
      }
    } catch (e) {
      print("🚨 [API] sInscrire Exception: $e");
    }
    return false;
  }
}
