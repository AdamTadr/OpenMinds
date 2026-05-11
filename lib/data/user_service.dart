import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/models/user_model.dart';

class UserService {
  // URL de base — à modifier selon l'environnement
  // 10.0.2.2 = localhost depuis l'émulateur Android
  static const String baseUrl = 'http://10.0.2.2:3000';

  // ================= API CALL: GET USER PROFILE =================
  /// Récupère le profil d'un utilisateur par son id.
  /// Endpoint : GET /users/:id
  Future<UserModel> getUserProfile(int userId) async {
    final uri = Uri.parse('$baseUrl/users/$userId');

    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return UserModel.fromJson(json);
    } else {
      throw Exception(
        'Impossible de charger le profil (HTTP ${response.statusCode})',
      );
    }
  }

  // ================= API CALL: PUT UPDATE USER PROFILE =================
  /// Met à jour le profil d'un utilisateur.
  /// Endpoint : PUT /users/:id
  Future<UserModel> updateUserProfile(int userId, UserModel user) async {
    final uri = Uri.parse('$baseUrl/sessions/$userId');

    final response = await http.put(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return UserModel.fromJson(json);
    } else {
      throw Exception(
        'Impossible de sauvegarder le profil (HTTP ${response.statusCode})',
      );
    }
  }
}
