import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/api/catalogue_service.dart';
import 'package:open_minds/data/models/formation_participant_data.dart';
import 'package:open_minds/data/models/session_participant_data.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/data/models/user.dart';

class EtatFormationsController {
  bool isLoading = true;
  String? errorMessage;
  
  List<CatalogueFormationData> userFormations = [];
  List<FormationParticipantData> formations = [];
  List<SessionParticipantData> sessions = [];

  Future<void> loadData() async {
    // 1. Attente que l'utilisateur soit chargé (évite le bug au démarrage)
    int retry = 0;
    while (User.currentUser == null && retry < 15) {
      await Future.delayed(const Duration(milliseconds: 200));
      retry++;
    }

    final user = User.currentUser;
    if (user == null) {
      isLoading = false;
      errorMessage = "Session utilisateur expirée.";
      return;
    }

    isLoading = true;
    errorMessage = null;

    try {
      // 2. Récupère les formations auxquelles l'utilisateur s'est intéressé
      userFormations = await CatalogueService.getUserCatalogue();

      // 3. Récupère les sessions et la progression réelle
      final url = "${Config.baseUrl}/get_session_data.php";
      final token = await User.getToken() ?? user.token;

      print("📡 [ETAT] Appel get_session_data pour: ${user.email}");

      final response = await http.post(
        Uri.parse(url),
        body: {
          'token': token,
          'id': user.id.toString(),
          'id_user': user.id.toString(),
          'id_group': user.idGroup?.toString() ?? '',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          // Mapping formations de progression
          formations = (data['formations'] as List)
              .map((f) => FormationParticipantData.fromJson(f))
              .toList();
          
          // Mapping sessions inscrites
          sessions = (data['sessions'] as List)
              .map((s) => SessionParticipantData.fromJson(s))
              .toList();
          
          print("✅ [ETAT] Succès: ${formations.length} formations, ${sessions.length} sessions.");
        } else {
          errorMessage = data['message'] ?? 'Erreur lors de la récupération.';
          print("⚠️ [ETAT] API error: $errorMessage");
        }
      } else {
        errorMessage = 'Erreur serveur (${response.statusCode}).';
      }
    } catch (e) {
      errorMessage = 'Problème de connexion au serveur.';
      print("🚨 [ETAT] EXCEPTION: $e");
    } finally {
      isLoading = false;
    }
  }
}
