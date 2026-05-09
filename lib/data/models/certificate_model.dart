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
    final grade = _toDouble(json['grade']) ?? 0;
    final outOf = _toDouble(json['outOf']) ?? 10;
    final scorePercentage = outOf == 0 ? 0 : ((grade / outOf) * 100).round();

    return CertificateModel(
      courseId: json['id'] as int? ?? json['courseId'] as int?,
      title: json['name'] as String? ?? json['title'] as String? ?? '',
      validationDate: DateTime.tryParse(
        json['evaluationDate'] as String? ?? '',
      ) ??
          DateTime.now(),
      score: json['score'] as int? ?? scorePercentage,
      pdfPath: json['pdfPath'] as String? ?? '',
      fileType: json['fileType'] as String? ?? 'PDF',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'courseId': courseId,
      'title': title,
      'validationDate': validationDate.toIso8601String(),
      'score': score,
      'pdfPath': pdfPath,
      'fileType': fileType,
    };
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  static String _monthLabel(int month) {
    const months = [
      '',
      'janv.',
      'févr.',
      'mars',
      'avr.',
      'mai',
      'juin',
      'juil.',
      'août',
      'sept.',
      'oct.',
      'nov.',
      'déc.',
    ];

    if (month < 1 || month > 12) return '';
    return months[month];
  }
}