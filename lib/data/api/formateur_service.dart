import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/data/models/user.dart';

class FormateurService {
  /// Récupère les formateurs appartenant au même groupe que l'utilisateur connecté
  static Future<List<FormateurData>> getFormateurs() async {
    debugPrint("📡 [API] Tentative de récupération des formateurs...");
    
    final token = await User.getToken();
    final currentUser = User.currentUser;

    if (token == null || token.isEmpty || currentUser == null) {
      debugPrint("❌ [API] Échec : Utilisateur non connecté ou token manquant.");
      throw Exception('Veuillez vous reconnecter.');
    }

    final url = '${Config.baseUrl}/get_formateurs.php';
    
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {'token': token},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true && data['formateurs'] != null) {
          final List rawList = data['formateurs'] as List;
          
          // On transforme en objets et on FILTRE par ID de groupe
          final List<FormateurData> filteredList = rawList
              .map((f) => FormateurData.fromJson(f as Map<String, dynamic>))
              .where((f) => f.idGroup == currentUser.idGroup)
              .toList();
              
          debugPrint("✅ [API] ${filteredList.length} formateur(s) du groupe ${currentUser.idGroup} récupéré(s).");
          return filteredList;
        }
        throw Exception(data['message'] ?? 'Aucun formateur trouvé.');
      } 

      throw Exception('Erreur serveur (${response.statusCode})');
    } catch (e) {
      debugPrint("❌ [API] Erreur lors de l'appel getFormateurs : $e");
      rethrow;
    }
  }
}
