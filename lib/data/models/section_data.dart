class SectionData {
  final String titre;
  final int type; // 1 = Texte, 2 = Vidéo, 3 = Quiz
  final String content;

  const SectionData({
    required this.titre,
    required this.type,
    required this.content,
  });

  String get typeLabel {
    switch (type) {
      case 1: return "Lecture";
      case 2: return "Vidéo";
      case 3: return "Quiz";
      default: return "Contenu";
    }
  }
}
