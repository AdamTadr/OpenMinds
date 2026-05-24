class FormationData {
  final int? id;
  final String name;
  final String? description;
  final String beginingDate;
  final String endDate;
  final int idGroup;

  const FormationData({
    this.id,
    required this.name,
    this.description,
    required this.beginingDate,
    required this.endDate,
    required this.idGroup,
  });

  factory FormationData.fromJson(Map<String, dynamic> json) {
    return FormationData(
      id: json['id'] as int?,
      name: json['name'] as String,
      description: json['description'] as String?,
      beginingDate: json['beginingDate'] as String,
      endDate: json['endDate'] as String,
      idGroup: json['id_1'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'name': name,
    'description': description ?? '',
    'beginingDate': beginingDate,
    'endDate': endDate,
    'id_1': idGroup,
  };
}