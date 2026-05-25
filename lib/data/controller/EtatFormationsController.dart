import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/formation_participant_data.dart';
import 'package:open_minds/data/models/session_participant_data.dart';
import 'package:open_minds/data/user.dart';

class EtatFormationsController {
  bool isLoading = true;
  String? errorMessage;
  List<FormationParticipantData> formations = [];
  List<SessionParticipantData> sessions = [];

  Future<void> loadData() async {
    isLoading = true;
    errorMessage = null;

    try {
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/get_session_data.php"),
        body: {'token': User.currentUser!.token},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          formations = (data['formations'] as List)
              .map((f) => FormationParticipantData.fromJson(f))
              .toList();
          sessions = (data['sessions'] as List)
              .map((s) => SessionParticipantData.fromJson(s))
              .toList();
        } else {
          errorMessage = data['message'] ?? 'Erreur inconnue.';
        }
      } else {
        errorMessage = 'Erreur serveur (${response.statusCode}).';
      }
    } catch (e) {
      errorMessage = 'Impossible de contacter le serveur.';
    } finally {
      isLoading = false;
    }
  }
}
