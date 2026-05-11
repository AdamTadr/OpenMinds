import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/certificate_model.dart';
import 'user.dart';
import 'config.dart';

class UserService {

  Map<String, String> _authHeaders() {
    return {
      'Authorization': 'Bearer ${User.currentUser?.token ?? ''}',
    };
  }


  // ====================================================
// MODE TEST — à supprimer avant la mise en production
// Simule un utilisateur connecté avec un token fixe
// ====================================================
  static void activerModeTest() {
    User.currentUser = User(
      id:        1,
      name:      'Martin',
      firstname: 'Alice',
      email:     'alice.martin@test.com',
      token:     'token_alice_test_001', // token inséré par seed.php
      tel:       '+33 6 11 22 33 44',
      city:      'Paris',
    );
  }
  // ================= API CALL: GET USER PROFILE =================
  // Future<User> getUserProfile(int userId) async {
  //   final response = await http.post(
  //     Uri.parse('${Config.baseUrl}/get_profile.php'),
  //     body: {
  //       'token': User.currentUser?.token ?? '',
  //       'id':    userId.toString(),
  //     },
  //   );
  //
  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     final json = data['user'] ?? data;
  //
  //     // fromJson attend (json, token) — on réutilise le token existant
  //     final token = User.currentUser?.token ?? '';
  //     return User.fromJson(json, token); // ← 2 arguments
  //   } else {
  //     throw Exception(
  //       'Impossible de charger le profil (HTTP ${response.statusCode})',
  //     );
  //   }
  // }
  Future<User> getUserProfile(int userId) async {
    final uri = Uri.parse('${Config.baseUrl}/get_profile.php?id=$userId');

    print('>>> URL appelée : $uri');
    print('>>> Token envoyé : ${User.currentUser?.token}');

    final response = await http.post(uri, body: {
      'token': User.currentUser?.token ?? '',
      'id':    userId.toString(),
    });

    print('>>> Status reçu : ${response.statusCode}');
    print('>>> Body reçu   : ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        return User.fromJson(data['user'], User.currentUser?.token ?? '');
      } else {
        throw Exception(data['message']);
      }
    } else {
      throw Exception('HTTP ${response.statusCode}');
    }
  }

  // ================= API CALL: POST UPDATE USER PROFILE =================
  // Future<User> updateUserProfile(int userId, User user) async {
  //   final uri = Uri.parse('${Config.baseUrl}/update_profile.php');
  //
  //   final body = user.toProfileJson(); // ← toProfileJson (pas toJson)
  //   body['id'] = userId.toString();
  //
  //   final response = await http.post(
  //     uri,
  //     headers: _authHeaders(),
  //     body: body,
  //   );
  //
  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     if (data['success'] == true) {
  //       final token = User.currentUser?.token ?? '';
  //       final json  = data['user'] ?? body;
  //       return User.fromJson(json, token); // ← 2 arguments
  //     } else {
  //       throw Exception(data['message'] ?? 'Erreur inconnue');
  //     }
  //   } else {
  //     throw Exception(
  //       'Impossible de sauvegarder le profil (HTTP ${response.statusCode})',
  //     );
  //   }
  // }
  // ================= API CALL: GET CERTIFICATES =================
  Future<List<CertificateModel>> getCertificates(int userId) async {
    final uri = Uri.parse('${Config.baseUrl}/get_certificates.php');

    print('>>> GET CERTIFICATES URL : $uri');

    final response = await http.post(uri, body: {
      'token': User.currentUser?.token ?? '',
      'id':    userId.toString(),
    });

    print('>>> GET CERTIFICATES status : ${response.statusCode}');
    print('>>> GET CERTIFICATES body   : ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        final list = data['certificates'] as List<dynamic>;
        return list
            .map((e) => CertificateModel.fromDatabaseJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(data['message']);
      }
    } else {
      throw Exception('HTTP ${response.statusCode}');
    }
  }

  Future<User> updateUserProfile(int userId, User user) async {
    final uri = Uri.parse('${Config.baseUrl}/update_profile.php');

    final body = user.toProfileJson();
    body['id']    = userId.toString();
    body['token'] = User.currentUser?.token ?? ''; // ← token dans le body

    print('>>> UPDATE URL   : $uri');
    print('>>> UPDATE body  : $body');

    final response = await http.post(uri, body: body);

    print('>>> UPDATE status : ${response.statusCode}');
    print('>>> UPDATE body   : ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        return User.fromJson(data['user'], User.currentUser?.token ?? '');
      } else {
        throw Exception(data['message']);
      }
    } else {
      throw Exception('HTTP ${response.statusCode}');
    }
  }
}