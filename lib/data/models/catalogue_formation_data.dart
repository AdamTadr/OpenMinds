class CatalogueFormationData {
  final int id;
  final String title;
  final String description;
  final String duration;
  final String level;
  final String? imagePath;

  const CatalogueFormationData({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.level,
    this.imagePath,
  });

  factory CatalogueFormationData.fromJson(Map<String, dynamic> json) {
    final parsedImagePath = json['picturePath'] ?? json['imagePath'];
    print("DEBUG: Parsing CatalogueFormationData (ID: ${json['id']}) - ImagePath found in JSON: $parsedImagePath");

    return CatalogueFormationData(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['name'] ?? json['title'] ?? '',
      description: json['description'] ?? '',
      duration: json['duration'] ?? 'Durée non spécifiée',
      level: json['level'] ?? 'Tous niveaux',
      imagePath: parsedImagePath,
    );
  }
}
