import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/user.dart';

class PhotoGestion {
  static final ImagePicker _picker = ImagePicker();

  /// Étape 1 : Sélectionner l'image et calculer son hash SHA256
  static Future<Map<String, dynamic>?> pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return null;

      final File file = File(pickedFile.path);
      final bytes = await file.readAsBytes();
      final String hash = sha256.convert(bytes).toString();

      return {
        'file': file,
        'name': pickedFile.name,
        'hash': hash,
      };
    } catch (e) {
      print("Erreur pickImage: $e");
      return null;
    }
  }

  /// Étape 2 : Envoyer l'image au script PHP via Multipart
  static Future<bool> uploadImage({
    required File file,
    required String name,
    required String hash,
    required int idCourse,
  }) async {
    try {
      final token = await User.getToken();
      final uri = Uri.parse("${Config.baseUrl}/upload_full.php");
      
      print("DEBUG: Début uploadImage...");
      print("DEBUG: URL = $uri");
      print("DEBUG: idCourse = $idCourse, name = $name");
      print("DEBUG: path = ${file.path}");

      var request = http.MultipartRequest("POST", uri);
      request.fields['token'] = token ?? '';
      request.fields['id_Course'] = idCourse.toString();
      request.fields['name'] = name;
      request.fields['contentHash'] = hash;
      request.fields['ressourceLink'] = "uploads/$name";

      request.files.add(await http.MultipartFile.fromPath('image', file.path));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      print("DEBUG: Status Code = ${response.statusCode}");
      print("DEBUG: Response Body = ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          print("DEBUG: Upload RÉUSSI sur le serveur.");
          return true;
        } else {
          print("DEBUG: ÉCHEC upload serveur: ${data['message']}");
        }
      } else {
        print("DEBUG: Erreur HTTP lors de l'upload.");
      }
      return false;
    } catch (e) {
      print("DEBUG: Exception lors de l'uploadImage: $e");
      return false;
    }
  }

  /// Fonction de décodage/affichage avec vérification d'intégrité (Hash)
  static Widget displayVerifiedImage(String ressourceLink, String expectedHash) {
    final String fullUrl = "${Config.baseUrl}/$ressourceLink";

    return FutureBuilder<http.Response>(
      future: http.get(Uri.parse(fullUrl)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || snapshot.data == null || snapshot.data!.statusCode != 200) {
          return const Center(child: Icon(Icons.broken_image, color: Colors.red, size: 50));
        }

        final bytes = snapshot.data!.bodyBytes;
        final String currentHash = sha256.convert(bytes).toString();

        if (currentHash != expectedHash) {
          return Container(
            padding: const EdgeInsets.all(8),
            color: Colors.red.shade50,
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.red),
                Text(
                  "L'image a été modifiée (Hash invalide)",
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return Image.memory(bytes, fit: BoxFit.cover);
      },
    );
  }
}
