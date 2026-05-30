import 'dart:convert';
import 'package:http/http.dart' as http;
import 'config.dart';

class StatsApi {
  static const String _url = "${Config.baseUrl}/get_stats.php";

  Future<Map<String, dynamic>?> fetchGlobalStats() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      print("Erreur StatsApi: $e");
    }
    return null;
  }
}
