import 'package:shared_preferences/shared_preferences.dart';

class User {
  final int id;
  final String name;
  final String firstname;
  final String email;
  final String token;
  int? idGroup; // Ajout de l'ID du groupe

  static User? currentUser;

  User({
    required this.id,
    required this.name,
    required this.firstname,
    required this.email,
    required this.token,
    this.idGroup,
  });

  factory User.fromJson(Map<String, dynamic> json, String token) {
    print("Construction de l'objet User pour: ${json['email']} avec token: $token");
    
    return User(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['nom'] ?? '',
      firstname: json['prenom'] ?? '',
      email: json['email'] ?? '',
      token: token,
      idGroup: json['id_group'] != null ? int.tryParse(json['id_group'].toString()) : null,
    );
  }

  static Future<void> saveToken(String? token) async {
    if (token == null || token.isEmpty) {
      print("Erreur: Tentative de sauvegarde d'un token nul ou vide.");
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    bool success = await prefs.setString('user_token', token);
    print("Token sauvegardé dans les prefs: $success");
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('user_token');
    print("Token lu dans les prefs: ${token != null ? 'TROUVÉ' : 'VIDE'}");
    return token;
  }

  static Future<void> logout() async {
    currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_token');
    print("Utilisateur déconnecté, token supprimé.");
  }
}
