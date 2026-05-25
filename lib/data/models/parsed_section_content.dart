import 'editor_content_block.dart';
import 'quiz_editor_models.dart';

/// Classes pour représenter le contenu déparsé de manière structurée
class ParsedTexteContent {
  final List<EditorContentBlock> blocks;
  ParsedTexteContent(this.blocks);
}

class ParsedVideoContent {
  final String url;
  final String description;
  ParsedVideoContent({required this.url, required this.description});
}

class ParsedQuizContent {
  final List<QuizQuestionBlock> questions;
  ParsedQuizContent(this.questions);
}
