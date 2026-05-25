class SectionData {
  final String titre;
  final int type; // 1 = Texte, 2 = Vidéo, 3 = Quiz
  final String content; // Le XML généré

  const SectionData({
    required this.titre,
    required this.type,
    required this.content,
  });
}
