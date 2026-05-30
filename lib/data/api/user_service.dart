import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/certificate_model.dart';
import '../models/user.dart';
import 'config.dart';

class UserService {

  // ================= API CALL: GET USER PROFILE =================
  Future<User> getUserProfile(int userId) async {
    final uri = Uri.parse('${Config.baseUrl}/get_profile.php');

    final response = await http.post(uri, body: {
      'token': User.currentUser?.token ?? '',
      'id':    userId.toString(),
    });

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
  Future<User> updateUserProfile(int userId, User user) async {
    final uri = Uri.parse('${Config.baseUrl}/update_profile.php');

    final body = user.toProfileJson();
    body['id']    = userId.toString();
    body['token'] = User.currentUser?.token ?? '';

    final response = await http.post(uri, body: body);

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

  // ================= API CALL: GET CERTIFICATES =================
  Future<List<CertificateModel>> getCertificates(int userId) async {
    final uri = Uri.parse('${Config.baseUrl}/get_certificates.php');

    final response = await http.post(uri, body: {
      'token': User.currentUser?.token ?? '',
      'id':    userId.toString(),
    });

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
}
