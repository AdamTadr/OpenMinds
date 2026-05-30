import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/user.dart';

class RegisterApi {
  static const String _url = "${Config.baseUrl}/register.php";

  Future<bool> register(String nom, String prenom, String city, String email, String password, String typeId) async {
    try {
      final response = await http.post(
        Uri.parse(_url),
        body: {
          'nom': nom,
          'prenom': prenom,
          'city': city,
          'email': email,
          'password': password,
          'type_id': typeId,
        },
      );

      // Log pour voir ce que le serveur répond réellement
      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true) {
          User.currentUser = User.fromJson(data['user'],data['token']);
          await User.saveToken(data['token']);
          return true;
        } else {
          print("Erreur API : ${data['message']}");
          return false;
        }
      }
      return false;
    } catch (e) {
      // Affiche l'erreur précise dans la console VS Code / Android Studio
      print("Erreur de connexion détaillée : $e");
      return false;
    }
  }
}