import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_minds/data/api/config.dart';
import 'package:open_minds/data/models/editor_content_block.dart';
import 'package:open_minds/data/models/quiz_editor_models.dart';
import 'package:open_minds/front/items/common/AppToast.dart';

class SectionEditorController {
  final TextEditingController titreSectionController = TextEditingController();
  
  // 1 = Texte, 2 = Vidéo, 3 = Quiz
  int typeSelectionne = 1;

  // State pour Texte
  final List<EditorContentBlock> texteBlocks = [EditorContentBlock(type: 'text')];
  
  // State pour Vidéo
  final TextEditingController videoUrlController = TextEditingController();
  final TextEditingController videoTitleController = TextEditingController();
  final TextEditingController videoDescController = TextEditingController();
  
  // State pour Quiz
  final List<QuizQuestionBlock> quizQuestions = [QuizQuestionBlock()];

  void dispose() {
    titreSectionController.dispose();
    for (var b in texteBlocks) b.dispose();
    videoUrlController.dispose();
    videoTitleController.dispose();
    videoDescController.dispose();
    for (var q in quizQuestions) q.dispose();
  }

  String _serializeTexte() {
    StringBuffer xml = StringBuffer();
    xml.writeln("<module_texte>");
    for (var block in texteBlocks) {
      xml.writeln("  <paragraphe>");
      if (block.type == 'subtitle') {
        xml.writeln("    <subtitle>${block.controller.text}</subtitle>");
      } else {
        xml.writeln("    <content>${block.controller.text}</content>");
      }
      xml.writeln("  </paragraphe>");
    }
    xml.writeln("</module_texte>");
    return xml.toString();
  }

  String _serializeVideo() {
    StringBuffer xml = StringBuffer();
    xml.writeln("<module_video>");
    xml.writeln("  <lien>${videoUrlController.text}</lien>");
    xml.writeln("  <texte>");
    xml.writeln("    <title>${videoTitleController.text}</title>");
    xml.writeln("    <content>${videoDescController.text}</content>");
    xml.writeln("  </texte>");
    xml.writeln("</module_video>");
    return xml.toString();
  }

  String _serializeQuiz() {
    StringBuffer xml = StringBuffer();
    xml.writeln("<module_quiz>");
    for (int i = 0; i < quizQuestions.length; i++) {
      final q = quizQuestions[i];
      xml.writeln("  <question id=\"${i + 1}\">");
      xml.writeln("    <title>${q.questionController.text}</title>");
      xml.writeln("    <choix>");
      for (var a in q.answers) {
        String type = a.isCorrect ? "correct" : "faux";
        xml.writeln("      <reponse type=\"$type\">${a.controller.text}</reponse>");
      }
      xml.writeln("    </choix>");
      xml.writeln("    <justification>${q.explanationController.text}</justification>");
      xml.writeln("  </question>");
    }
    xml.writeln("</module_quiz>");
    return xml.toString();
  }

  Future<void> handleCreateSection(BuildContext context) async {
    String sectionTitle = titreSectionController.text.trim();
    if (sectionTitle.isEmpty) {
      AppToast.show(context, "Le titre de la section est obligatoire.");
      return;
    }

    String resultXml = "";

    if (typeSelectionne == 1) {
      resultXml = _serializeTexte();
    } else if (typeSelectionne == 2) {
      if (videoUrlController.text.isEmpty) {
        AppToast.show(context, "Le lien YouTube est obligatoire.");
        return;
      }
      resultXml = _serializeVideo();
    } else if (typeSelectionne == 3) {
      resultXml = _serializeQuiz();
    }

    try {
      final response = await http.post(
        Uri.parse("${Config.baseUrl}/create_section.php"),
        body: {
          'title': sectionTitle,
          'content': resultXml,
          'type': typeSelectionne.toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          if (!context.mounted) return;
          AppToast.show(context, "Section créée avec succès !", color: Colors.green);
          Navigator.of(context).pop();
        } else {
          if (!context.mounted) return;
          AppToast.show(context, "Erreur: ${data['message']}");
        }
      } else {
        if (!context.mounted) return;
        AppToast.show(context, "Erreur serveur: ${response.statusCode}");
      }
    } catch (e) {
      if (!context.mounted) return;
      AppToast.show(context, "Erreur de connexion: $e");
    }
  }
}
