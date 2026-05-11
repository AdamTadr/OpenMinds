import 'dart:convert';
import 'package:http/http.dart' as http;
import 'config.dart';
import '../models/group_data.dart';

class GroupApi {
  static Future<List<GroupData>> fetchGroups() async {
    try {
      final response = await http.get(Uri.parse("${Config.baseUrl}/get_groups.php"));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => GroupData.fromJson(json)).toList();
      }
    } catch (e) {
      print("Erreur fetchGroups : $e");
    }
    return [];
  }

  static Future<bool> joinGroup(int userId, int groupId) async {
    try {
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/join_group.php"),
        body: {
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
