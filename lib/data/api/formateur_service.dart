import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/data/user.dart';

class FormateurService {
  /// Récupère tous les utilisateurs ayant le rôle "Formateur"
  static Future<List<FormateurData>> getFormateurs() async {
    final token = await User.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Token manquant, veuillez vous reconnecter.');
    }

    final response = await http.post(
      Uri.parse('${Config.baseUrl}/get_formateurs.php'),
      body: {'token': token}, // même pattern que check_auth.php
    ).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['success'] == true && data['formateurs'] != null) {
        return (data['formateurs'] as List)
            .map((f) => FormateurData.fromJson(f as Map<String, dynamic>))
            .toList();
      }
      throw Exception(data['message'] ?? 'Aucun formateur retourné.');
    }

    throw Exception('Erreur serveur (${response.statusCode})');
  }
}