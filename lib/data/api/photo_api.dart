import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/models/user.dart';
import 'config.dart';

class PhotoApi {
  /// UPLOAD IMAGE FORMATION (Course)
  static Future<bool> uploadCourseImage({
    required File file,
    required String name,
    required String hash,
    required int idCourse,
  }) async {
    try {
      final uri = Uri.parse("${Config.baseUrl}/upload_full.php");
      print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
      print("🚀 [PhotoApi] UPLOAD IMAGE UNIQUE : $name");
      print("🆔 Formation ID: $idCourse");

      var request = http.MultipartRequest("POST", uri);
      request.fields['token'] = User.currentUser?.token ?? '';
      request.fields['id_Course'] = idCourse.toString();
      request.fields['id_course'] = idCourse.toString(); // Double sécurité
      request.fields['name'] = name;
      request.fields['contentHash'] = hash;
      request.fields['ressourceLink'] = "uploads/$name";

      // On force le nom du fichier envoyé au serveur via 'filename'
      request.files.add(await http.MultipartFile.fromPath(
        'image', 
        file.path,
        filename: name 
      ));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      print("📥 Réponse PHP upload_full : ${response.body}");
      print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['success'] == true;
      }
      return false;
    } catch (e) {
      print("🚨 [PhotoApi] EXCEPTION UPLOAD: $e");
      return false;
    }
  }

  /// RÉCUPÉRATION DES BYTES
  static Future<Uint8List?> fetchImageBytes(String ressourceLink) async {
    try {
      final String fullUrl = "${Config.baseUrl}/$ressourceLink";
      final response = await http.get(Uri.parse(fullUrl));
      if (response.statusCode == 200) return response.bodyBytes;
      return null;
    } catch (e) {
      return null;
    }
  }

  /// UPLOAD PHOTO DE PROFIL
  static Future<String?> uploadProfilePicture(int userId, File imageFile) async {
    try {
      final uri = Uri.parse('${Config.baseUrl}/upload_profile_picture.php');
      var request = http.MultipartRequest('POST', uri);
      request.fields['token'] = User.currentUser?.token ?? '';
      request.fields['id'] = userId.toString();
      
      final String uniqueName = "profile_${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg";
      request.files.add(await http.MultipartFile.fromPath('image', imageFile.path, filename: uniqueName));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) return data['picturePath'];
      }
    } catch (e) {
      print("🚨 [PhotoApi] EXCEPTION PROFIL: $e");
    }
    return null;
  }
}
