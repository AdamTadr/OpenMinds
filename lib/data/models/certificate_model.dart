class CertificateModel {
  final int? courseId;
  final String title;
  final DateTime validationDate;
  final int score;
  final String pdfPath;
  final String fileType;

  const CertificateModel({
    this.courseId,
    required this.title,
    required this.validationDate,
    required this.score,
    required this.pdfPath,
    this.fileType = 'PDF',
  });

  String get scoreLabel => '$score%';

  String get validationDateLabel {
    return 'Validé le ${validationDate.day} ${_monthLabel(validationDate.month)} ${validationDate.year}';
  }

  String get subtitleLabel => '$validationDateLabel · Score $scoreLabel';

  factory CertificateModel.fromDatabaseJson(Map<String, dynamic> json) {
    // Conversion sécurisée des nombres
    final grade = _toDouble(json['grade']) ?? 0;
    final outOf = _toDouble(json['outOf']) ?? 10;
    final scorePercentage = outOf == 0 ? 0 : ((grade / outOf) * 100).round();

    // Récupération sécurisée de l'ID (parfois id, parfois courseId, parfois String)
    final rawId = json['id'] ?? json['courseId'];
    final parsedId = int.tryParse(rawId?.toString() ?? '');

    return CertificateModel(
      courseId: parsedId,
      title: json['name'] as String? ?? json['title'] as String? ?? 'Formation',
      validationDate: DateTime.tryParse(json['evaluationDate'] as String? ?? '') ?? DateTime.now(),
      score: int.tryParse(json['score']?.toString() ?? '') ?? scorePercentage,
      pdfPath: json['pdfPath'] as String? ?? '',
      fileType: json['fileType'] as String? ?? 'PDF',
    );
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  static String _monthLabel(int month) {
    const months = ['', 'janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin', 'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'];
    if (month < 1 || month > 12) return '';
    return months[month];
  }
}
