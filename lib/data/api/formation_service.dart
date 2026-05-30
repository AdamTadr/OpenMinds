import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/session_form_data.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/models/user.dart';

class FormationService {
  /// Récupère les sections d'une formation avec debug total
  static Future<List<SectionData>> getSections(int courseId) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/get_sections.php";

    debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
    debugPrint("🎯 [DEBUG SERVICE] Récupération sections pour ID: $courseId");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'token': token ?? '',
          'id_course': courseId.toString(),
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List list = (data['sections'] ?? []) as List;
          debugPrint("✅ ${list.length} sections reçues.");
          
          return list.map((s) {
            debugPrint("   📄 JSON BRUT: $s");

            final String rawType = (s['name_Type'] ?? s['type'] ?? '').toString().trim();
            final String rawTitle = (s['title'] ?? s['titre'] ?? 'Sans titre').toString();
            final String content = s['content'] ?? '';
            
            int typeInt = 1; // Texte par défaut
            
            String typeLower = rawType.toLowerCase();
            String titleLower = rawTitle.toLowerCase();

            if (typeLower.contains('vid') || typeLower.contains('video')) {
              typeInt = 2;
            } else if (typeLower.contains('quiz') || typeLower.contains('qcm') || titleLower.contains('quiz') || titleLower.contains('qcm')) {
              typeInt = 3;
            }

            debugPrint("   ⚙️ DÉDUCTION: '$rawTitle' -> Type App: $typeInt (Basé sur Type:'$rawType')");

            return SectionData(
              titre: rawTitle,
              type: typeInt,
              content: content,
            );
          }).toList();
        } else {
          debugPrint("❌ ERREUR SERVEUR: ${data['message']}");
        }
      } else {
        debugPrint("❌ ERREUR HTTP: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("🚨 EXCEPTION CRITIQUE: $e");
    }
    debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
    return [];
  }

  /// Vérifie si l'utilisateur a déjà validé ce QCM (déjà présent dans evaluation)
  static Future<Map<String, dynamic>> checkEvaluationStatus(int courseId) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/check_evaluation.php";

    debugPrint("📡 [CHECK_EVAL] Vérification pour Course ID: $courseId");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'token': token ?? '',
          'id_course': courseId.toString(),
        },
      ).timeout(const Duration(seconds: 10));

      debugPrint("📥 [CHECK_EVAL] Réponse: ${response.body}");
      return json.decode(response.body);
    } catch (e) {
      debugPrint("🚨 [CHECK_EVAL] EXCEPTION : $e");
      return {'success': false, 'message': 'Erreur de connexion'};
    }
  }

  /// Enregistre le résultat d'un QCM de session dans la table Evaluation
  static Future<Map<String, dynamic>> saveSessionEvaluation({
    required int courseId,
    required int score,
    required int outOf,
    required bool isCounted,
  }) async {
    final token = await User.getToken();
    final url = "${Config.baseUrl}/save_evaluation.php";

    debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
    debugPrint("📡 [SAVE_EVAL] Envoi des résultats...");
    debugPrint("   • Course ID: $courseId");
    debugPrint("   • Score: $score / $outOf");
    debugPrint("   • Is Counted (>=70%): $isCounted");

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'token': token ?? '',
          'id_course': courseId.toString(),
          'grade': score.toString(),
          'outOf': outOf.toString(),
          'isCounted': isCounted ? '1' : '0',
        },
      ).timeout(const Duration(seconds: 10));

      debugPrint("📥 [SAVE_EVAL] Réponse brute: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data;
      } else {
        return {'success': false, 'message': 'Erreur serveur HTTP ${response.statusCode}'};
      }
    } catch (e) {
      debugPrint("🚨 [SAVE_EVAL] EXCEPTION : $e");
      return {'success': false, 'message': 'Erreur de connexion : $e'};
    } finally {
      debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
    }
  }

  /// CRÉATION COMPLÈTE
  static Future<int> creerFormationComplete({
    required String titre,
    required String description,
    required String format,
    required List<SessionFormData> sessions,
    required List<SectionData> sections,
    int? idImage,
  }) async {
    final token = await User.getToken();
    final String groupVal = (User.currentUser?.idGroup ?? 1).toString();
    
    // Calcul des dates extrêmes de la formation
    final allBeginDates = sessions.map((s) => s.beginingDate).toList()..sort();
    final allEndDates = sessions.map((s) => s.endDate).toList()..sort();
    
    final Map<String, String> formationBody = {
      'token': token ?? '',
      'name': titre,
      'description': description,
      'beginingDate': _formatDate(allBeginDates.first),
      'endDate': _formatDate(allEndDates.last),
      'id_group': groupVal,
      'id_Group': groupVal,
    };
    if (idImage != null) formationBody['idContent'] = idImage.toString();

    final formationRes = await http.post(Uri.parse('${Config.baseUrl}/create_formation.php'), body: formationBody);
    final formationData = json.decode(formationRes.body);

    if (formationData['success'] != true) throw Exception("Erreur formation : ${formationData['message']}");
    final int idFormation = int.parse(formationData['id'].toString());

    await _creerSessions(idFormation, sessions, token);
    await _creerSections(idFormation, sections, token);
    return idFormation;
  }

  /// MISE À JOUR COMPLÈTE
  static Future<void> modifierFormationComplete({
    required int idFormation,
    required String titre,
    required String description,
    required String format,
    required List<SessionFormData> sessions,
    required List<SectionData> sections,
  }) async {
    final token = await User.getToken();
    
    final allBeginDates = sessions.map((s) => s.beginingDate).toList()..sort();
    final allEndDates = sessions.map((s) => s.endDate).toList()..sort();

    final response = await http.post(
      Uri.parse('${Config.baseUrl}/update_formation.php'),
      body: {
        'token': token ?? '',
        'id_course': idFormation.toString(),
        'name': titre,
        'description': description,
        'beginingDate': _formatDate(allBeginDates.first),
        'endDate': _formatDate(allEndDates.last),
      },
    );

    final data = json.decode(response.body);
    if (data['success'] != true) throw Exception("Erreur update : ${data['message']}");

    await _creerSessions(idFormation, sessions, token);
    await _creerSections(idFormation, sections, token);
  }

  static Future<void> _creerSessions(int idFormation, List<SessionFormData> sessions, String? token) async {
    for (int i = 0; i < sessions.length; i++) {
      final session = sessions[i];
      final idSession = session.generateId(idFormation, i + 1);
      final Map<String, String> sessionBody = {
        'token': token ?? '',
        'id': idSession,
        'beginingDate': _formatDate(session.beginingDate),
        'endDate': _formatDate(session.endDate),
        'startTime': '${session.startTime}:00',
        'endTime': '${session.endTime}:00',
        'place': session.place,
        'isOnline': session.isOnline ? '1' : '0',
        'isOpen': '0',
        'maxPlaces': session.maxPlaces.toString(),
        'id_Course': idFormation.toString(),
        'id_course': idFormation.toString(),
      };
      final res = await http.post(Uri.parse('${Config.baseUrl}/create_session.php'), body: sessionBody);
      if (json.decode(res.body)['success'] == true) {
        for (final formateur in session.formateursAssignes) {
          if (formateur.id == null) continue;
          await http.post(
            Uri.parse('${Config.baseUrl}/assign_formateur.php'),
            body: {'token': token ?? '', 'id_User': formateur.id.toString(), 'id_Session': idSession},
          );
        }
      }
    }
  }

  static Future<void> _creerSections(int idFormation, List<SectionData> sections, String? token) async {
    for (int i = 0; i < sections.length; i++) {
      final section = sections[i];
      String typeLabel = 'Texte';
      if (section.type == 2) typeLabel = 'Vidéo'; else if (section.type == 3) typeLabel = 'Quiz';

      final Map<String, String> sectionBody = {
        'token': token ?? '',
        'title': section.titre,
        'content': section.content,
        'type': typeLabel,
        'id_course': idFormation.toString(), 
        'id_Course': idFormation.toString(), 
      };
      await http.post(Uri.parse('${Config.baseUrl}/create_section.php'), body: sectionBody);
    }
  }

  static String _formatDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
