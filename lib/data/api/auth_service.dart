import 'dart:convert';
import 'package:http/http.dart' as http;
import '../user.dart';
import 'config.dart';

class AuthService {
  static Future<bool> tryAutoLogin() async {
    print("Tentative d'auto-login...");
    
    String? token;
    try {
      token = await User.getToken();
    } catch (e) {
      print("Erreur lors de la lecture du token dans SharedPreferences: $e");
      return false;
    }

    if (token == null || token.isEmpty) {
      print("Aucun token trouvé localement.");
      return false;
    }

    print("Token trouvé localement, vérification avec le serveur...");

    try {
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/check_auth.php"),
        body: {'token': token},
      ).timeout(const Duration(seconds: 5));

      print("Réponse du serveur: ${response.statusCode}");
      print("Corps de la réponse: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          if (data['user'] != null) {
            User.currentUser = User.fromJson(data['user'], token);
            print("Auto-login réussi pour: ${User.currentUser?.email}");
            return true;
          } else {
            print("Erreur: success true mais données user manquantes.");
          }
        } else {
          print("Token rejeté par le serveur: ${data['message'] ?? 'Raison inconnue'}");
          await User.logout();
        }
      } else {
        print("Erreur serveur (Code ${response.statusCode})");
      }
    } catch (e) {
      print("Erreur lors de l'appel check_auth: $e");
    }

    return false;
  }
}
