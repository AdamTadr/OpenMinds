import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/session_form_data.dart';
import 'package:open_minds/data/user.dart';

class FormationService {
  static Future<int> creerFormationComplete({
    required String titre,
    required String description,
    required String format,
    required List<SessionFormData> sessions,
  }) async {
    final token = await User.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Token manquant, veuillez vous reconnecter.');
    }

    if (sessions.isEmpty) {
      throw Exception('Ajoutez au moins une session avant de sauvegarder.');
    }

    // ── 1. Dates globales de la formation ────────────────────────────────────
    final dates = sessions.map((s) => s.date).toList()..sort();
    final beginingDate = _formatDate(dates.first);
    final endDate = _formatDate(dates.last);

    // ── 2. Créer la formation ────────────────────────────────────────────────
    final formationRes = await http.post(
      Uri.parse('${Config.baseUrl}/create_formation.php'),
      body: {
        'token': token,
        'name': titre,
        'description': description,
        'beginingDate': beginingDate,
        'endDate': endDate,
        'id_1': (User.currentUser?.idGroup ?? 1).toString(),
      },
    ).timeout(const Duration(seconds: 10));

    final formationData = json.decode(formationRes.body);
    if (formationData['success'] != true) {
      throw Exception(formationData['message'] ?? 'Erreur création formation.');
    }

    final int idFormation = formationData['id'] as int;

    // ── 3. Créer chaque session ──────────────────────────────────────────────
    for (int i = 0; i < sessions.length; i++) {
      final session = sessions[i];
      final idSession = session.generateId(idFormation, i + 1);

      final sessionRes = await http.post(
        Uri.parse('${Config.baseUrl}/create_session.php'),
        body: {
          'token': token,
          'id': idSession,
          'beginingDate': _formatDate(session.date),
          'endDate': _formatDate(session.date),
          'startTime': '${session.startTime}:00',
          'endTime': '${session.endTime}:00',
          'place': session.place,
          'isOnline': session.isOnline ? '1' : '0',
          'isOpen': '0',
          'maxPlaces': session.maxPlaces.toString(),
          'id_Course': idFormation.toString(),
        },
      ).timeout(const Duration(seconds: 10));

      final sessionData = json.decode(sessionRes.body);
      if (sessionData['success'] != true) {
        throw Exception(sessionData['message'] ?? 'Erreur session #${i + 1}.');
      }

      // ── 4. Assigner les formateurs ─────────────────────────────────────────
      for (final formateur in session.formateursAssignes) {
        if (formateur.id == null) continue;

        await http.post(
          Uri.parse('${Config.baseUrl}/assign_formateur.php'),
          body: {
            'token': token,
            'id_User': formateur.id.toString(),
            'id_Session': idSession,
          },
        ).timeout(const Duration(seconds: 10));
        // On ne bloque pas si l'assignation échoue
      }
    }

    return idFormation;
  }

  static String _formatDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}