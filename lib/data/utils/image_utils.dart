import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_minds/data/api/config.dart';

class ImageUtils {
  static final ImagePicker _picker = ImagePicker();

  /// Retourne l'URL complète d'une image à partir de son chemin relatif.
  static String getFullUrl(String? path) {
    if (path == null || path.isEmpty) return "";
    if (path.startsWith('http')) return path;
    // Supprime le slash initial si présent pour éviter les doubles slashes
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return "${Config.baseUrl}/$cleanPath";
  }

  /// Sélectionne une image depuis la galerie et retourne son fichier, son nom et son hash SHA256.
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
      print("Erreur ImageUtils.pickImage: $e");
      return null;
    }
  }

  /// Calcule le hash SHA256 d'un fichier.
  static Future<String> calculateHash(File file) async {
    final bytes = await file.readAsBytes();
    return sha256.convert(bytes).toString();
  }
}
