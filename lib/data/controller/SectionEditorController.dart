import 'package:flutter/material.dart';
import 'package:open_minds/data/models/editor_content_block.dart';
import 'package:open_minds/data/models/quiz_editor_models.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/utils/section_parser.dart';
import 'package:open_minds/front/items/common/AppToast.dart';

class SectionEditorController {
  final TextEditingController titreSectionController = TextEditingController();
  
  // 1 = Texte, 2 = Vidéo, 3 = Quiz
  int typeSelectionne = 1;

  // State pour Texte
  List<EditorContentBlock> texteBlocks = [EditorContentBlock(type: 'text')];
  
  // State pour Vidéo
  final TextEditingController videoUrlController = TextEditingController();
  final TextEditingController videoTitleController = TextEditingController();
  final TextEditingController videoDescController = TextEditingController();
  
  // State pour Quiz
  List<QuizQuestionBlock> quizQuestions = [QuizQuestionBlock()];

  void dispose() {
    titreSectionController.dispose();
    for (var b in texteBlocks) b.dispose();
    videoUrlController.dispose();
    videoTitleController.dispose();
    videoDescController.dispose();
    for (var q in quizQuestions) q.dispose();
  }

  /// Pré-remplit le contrôleur avec les données d'une section existante
  void loadSection(SectionData section) {
    titreSectionController.text = section.titre;
    typeSelectionne = section.type;

    if (typeSelectionne == 1) {
      texteBlocks = SectionParser.parseTexte(section.content);
    } else if (typeSelectionne == 2) {
      final videoData = SectionParser.parseVideo(section.content);
      videoUrlController.text = videoData['url'] ?? '';
      videoTitleController.text = videoData['title'] ?? '';
      videoDescController.text = videoData['description'] ?? '';
    } else if (typeSelectionne == 3) {
      quizQuestions = SectionParser.parseQuiz(section.content);
    }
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

  SectionData? validateAndGetSection(BuildContext context) {
    String sectionTitle = titreSectionController.text.trim();
    if (sectionTitle.isEmpty) {
      AppToast.show(context, "Le titre de la section est obligatoire.");
      return null;
    }

    String resultXml = "";
    if (typeSelectionne == 1) {
      resultXml = _serializeTexte();
    } else if (typeSelectionne == 2) {
      if (videoUrlController.text.isEmpty) {
        AppToast.show(context, "Le lien YouTube est obligatoire.");
        return null;
      }
      resultXml = _serializeVideo();
    } else {
      resultXml = _serializeQuiz();
    }

    return SectionData(
      titre: sectionTitle,
      type: typeSelectionne,
      content: resultXml,
    );
  }
}
