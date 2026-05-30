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
  
  // Liste des formations auxquelles l'utilisateur est inscrit (via getUserCatalogue/Token)
  List<CatalogueFormationData> userFormations = [];
  
  // Données de progression détaillées (via get_session_data/Token)
  List<FormationParticipantData> formations = [];
  List<SessionParticipantData> sessions = [];

  Future<void> loadData() async {
    print("DEBUG [EtatFormationsController]: Démarrage de loadData()...");
    isLoading = true;
    errorMessage = null;

    try {
      // 1. Appel de getUserCatalogue (qui utilise le Token)
      print("DEBUG [EtatFormationsController]: Appel de CatalogueService.getUserCatalogue()...");
      userFormations = await CatalogueService.getUserCatalogue();
      print("DEBUG [EtatFormationsController]: getUserCatalogue() a retourné ${userFormations.length} formations.");

      // 2. Récupération des données de progression (via Token)
      final url = "${Config.baseUrl}/get_session_data.php";
      final token = User.currentUser?.token ?? '';
      print("DEBUG [EtatFormationsController]: Appel de $url avec token: ${token.isNotEmpty ? token.substring(0, 5) + '...' : 'VIDE'}");

      final response = await http.post(
        Uri.parse(url),
        body: {'token': token},
      ).timeout(const Duration(seconds: 10));

      print("DEBUG [EtatFormationsController]: Réponse get_session_data Status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print("DEBUG [EtatFormationsController]: Body get_session_data: ${response.body}");

        if (data['success'] == true) {
          formations = (data['formations'] as List)
              .map((f) => FormationParticipantData.fromJson(f))
              .toList();
          sessions = (data['sessions'] as List)
              .map((s) => SessionParticipantData.fromJson(s))
              .toList();
          print("DEBUG [EtatFormationsController]: Succès. ${formations.length} formations de progression et ${sessions.length} sessions trouvées.");
        } else {
          errorMessage = data['message'] ?? 'Erreur lors de la récupération des données.';
          print("DEBUG [EtatFormationsController]: API retournée success=false : $errorMessage");
        }
      } else {
        errorMessage = 'Erreur serveur (${response.statusCode}).';
        print("DEBUG [EtatFormationsController]: Erreur HTTP ${response.statusCode}");
      }
    } catch (e) {
      errorMessage = 'Impossible de contacter le serveur.';
      print("DEBUG [EtatFormationsController]: EXCEPTION : $e");
    } finally {
      isLoading = false;
      print("DEBUG [EtatFormationsController]: Chargement terminé. isLoading = false");
    }
  }
}
