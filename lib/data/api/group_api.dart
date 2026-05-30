import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/models/user.dart';
import 'config.dart';
import '../models/group_data.dart';

class GroupApi {
  static Future<List<GroupData>> fetchGroups() async {
    try {
      final token = await User.getToken();
      
      // On passe en POST pour envoyer le token, comme pour vos autres APIs
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/get_groups.php"),
        body: {'token': token ?? ''},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print("DEBUG GroupApi: ${response.body}");

        if (data is Map) {
          // On cherche la liste dans différentes clés possibles (groups, groupes, data...)
          dynamic list = data['groups'] ?? data['groupes'] ?? data['data'];
          
          if (list is List) {
            return list.map((json) => GroupData.fromJson(json)).toList();
          }
        } else if (data is List) {
          return data.map((json) => GroupData.fromJson(json)).toList();
        }
      } else {
        print("Erreur serveur get_groups: ${response.statusCode}");
      }
    } catch (e) {
      print("Erreur fetchGroups : $e");
    }
    return [];
  }

  static Future<bool> joinGroup(int userId, int groupId) async {
    try {
      final token = await User.getToken();
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/join_group.php"),
        body: {
          'token': token ?? '',
          'user_id': userId.toString(),
          'group_id': groupId.toString(),
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['success'] == true;
      }
    } catch (e) {
      print("Erreur joinGroup : $e");
    }
    return false;
  }
}
