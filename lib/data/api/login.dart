import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/User.dart';

class LoginApi {
  static const String _url = "${Config.baseUrl}/login.php";

  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(_url),
        body: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true) {
          User.currentUser = User.fromJson(data['user']);
          return true;
        } else {
          print("Erreur : ${data['message']}");
          return false;
        }
      }
      return false;
    } catch (e) {
      print("Erreur de connexion : $e");
      return false;
    }
  }
}
