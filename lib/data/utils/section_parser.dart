import 'package:xml/xml.dart';
import '../models/editor_content_block.dart';
import '../models/quiz_editor_models.dart';

class SectionParser {
  /// Décode le XML d'un module texte en liste de blocs d'éditeur
  static List<EditorContentBlock> parseTexte(String xmlString) {
    final document = XmlDocument.parse(xmlString);
    final paragraphs = document.findAllElements('paragraphe');
    List<EditorContentBlock> blocks = [];

    for (var p in paragraphs) {
      final subtitle = p.findElements('subtitle').firstOrNull?.innerText;
      final content = p.findElements('content').firstOrNull?.innerText;

      if (subtitle != null) {
        blocks.add(EditorContentBlock(type: 'subtitle', text: subtitle));
      }
      if (content != null) {
        blocks.add(EditorContentBlock(type: 'text', text: content));
      }
    }
    return blocks;
  }

  /// Décode le XML d'un module vidéo
  static Map<String, String> parseVideo(String xmlString) {
    final document = XmlDocument.parse(xmlString);
    final lien = document.findAllElements('lien').firstOrNull?.innerText ?? '';
    final title = document.findAllElements('title').firstOrNull?.innerText ?? '';
    final content = document.findAllElements('content').firstOrNull?.innerText ?? '';

    return {
      'url': lien,
      'title': title,
      'description': content,
    };
  }

  /// Décode le XML d'un module quiz en liste de questions
  static List<QuizQuestionBlock> parseQuiz(String xmlString) {
    final document = XmlDocument.parse(xmlString);
    final questionsXml = document.findAllElements('question');
    List<QuizQuestionBlock> questions = [];

    for (var qXml in questionsXml) {
      final qBlock = QuizQuestionBlock();
      qBlock.questionController.text = qXml.findElements('title').firstOrNull?.innerText ?? '';
      qBlock.explanationController.text = qXml.findElements('justification').firstOrNull?.innerText ?? '';

      qBlock.answers.clear();
      final choices = qXml.findAllElements('reponse');
      for (var c in choices) {
        final answer = QuizAnswer();
        answer.controller.text = c.innerText;
        answer.isCorrect = c.getAttribute('type') == 'correct';
        qBlock.answers.add(answer);
      }
      questions.add(qBlock);
    }
    return questions;
  }
}
