import 'package:shared_preferences/shared_preferences.dart';

class User {
  final int id;
  final String name;
  final String firstname;
  final String email;
  final String token;
  int? idGroup;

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
    // On essaie de récupérer l'id_group avec les deux casses possibles (id_group ou id_Group)
    final int? groupVal = json['id_Group'] != null 
        ? int.tryParse(json['id_Group'].toString()) 
        : (json['id_group'] != null ? int.tryParse(json['id_group'].toString()) : null);

    print("Construction User - ID: ${json['id']}, Group: $groupVal");

    return User(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['nom'] ?? '',
      firstname: json['prenom'] ?? '',
      email: json['email'] ?? '',
      token: token,
      idGroup: groupVal,
    );
  }

  static Future<void> saveToken(String? token) async {
    if (token == null || token.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_token', token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_token');
  }

  static Future<void> logout() async {
    currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_token');
  }
}
