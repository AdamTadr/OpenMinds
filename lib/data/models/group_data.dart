class GroupData {
  final int id;
  final String label;

  const GroupData({
    required this.id,
    required this.label,
  });

  factory GroupData.fromJson(Map<String, dynamic> json) {
    return GroupData(
      id: int.parse(json['id'].toString()),
      label: json['label'] ?? '',
    );
  }
}
