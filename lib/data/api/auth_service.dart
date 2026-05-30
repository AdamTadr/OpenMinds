import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import 'config.dart';

class AuthService {
  static Future<bool> tryAutoLogin() async {
    print("--------------------------------------------------");
    print("🚀 [AUTH] Démarrage de la tentative d'auto-login...");
    
    String? token;
    try {
      token = await User.getToken();
      print("🔎 [AUTH] Token stocké trouvé: ${token != null ? (token.length > 10 ? token.substring(0, 10) + '...' : token) : 'AUCUN'}");
    } catch (e) {
      print("🚨 [AUTH] Erreur critique lors de la lecture du token: $e");
      return false;
    }

    if (token == null || token.isEmpty) {
      print("⚠️ [AUTH] Aucun token disponible. L'utilisateur doit se connecter manuellement.");
      return false;
    }

    final String url = "${Config.baseUrl}/check_auth.php";
    print("📡 [AUTH] Vérification du token sur: $url");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {'token': token},
      ).timeout(const Duration(seconds: 5));

      print("📥 [AUTH] Réponse du serveur reçue (Code: ${response.statusCode})");
      print("📄 [AUTH] Corps de la réponse: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          if (data['user'] != null) {
            // On initialise l'utilisateur global
            User.currentUser = User.fromJson(data['user'], token);
            
            print("✅ [AUTH] Auto-login RÉUSSI !");
            print("👤 Utilisateur: ${User.currentUser?.fullName} (${User.currentUser?.email})");
            print("👥 Groupe ID: ${User.currentUser?.idGroup}");
            print("🎭 Rôle: ${User.currentUser?.role}");
            print("--------------------------------------------------");
            return true;
          } else {
            print("⚠️ [AUTH] Alerte: Le serveur a renvoyé success=true mais 'user' est null.");
          }
        } else {
          print("❌ [AUTH] Token rejeté par le serveur: ${data['message'] ?? 'Raison inconnue'}");
          print("🧹 [AUTH] Nettoyage du token invalide...");
          await User.logout();
        }
      } else {
        print("❌ [AUTH] Erreur serveur HTTP ${response.statusCode}");
      }
    } catch (e) {
      print("🚨 [AUTH] Exception lors de la requête de vérification: $e");
    }

    print("--------------------------------------------------");
    return false;
  }
}
