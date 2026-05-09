class UserProfileModel {
  final int? id;
  final String firstName;
  final String lastName;
  final String email;
  final String role;
  final String? picturePath;
  final String? city;
  final String? phone;
  final int? groupId;
  final int? roleId;

  final int completedTrainingsCount;
  final int certificatesCount;
  final int averageScore;

  const UserProfileModel({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    this.picturePath,
    this.city,
    this.phone,
    this.groupId,
    this.roleId,
    required this.completedTrainingsCount,
    required this.certificatesCount,
    required this.averageScore,
  });

  String get fullName => '$firstName $lastName';

  String get initials {
    final firstInitial = firstName.isNotEmpty ? firstName[0] : '';
    final lastInitial = lastName.isNotEmpty ? lastName[0] : '';
    return '$firstInitial$lastInitial'.toUpperCase();
  }

  String get averageScoreLabel => '$averageScore%';

  factory UserProfileModel.fromDatabaseJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] as int?,
      firstName: json['firstname'] as String? ?? json['firstName'] as String? ?? '',
      lastName: json['name'] as String? ?? json['lastName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['roleName'] as String? ?? json['role'] as String? ?? '',
      picturePath: json['picturePath'] as String?,
      city: json['city'] as String?,
      phone: json['tel'] as String? ?? json['phone'] as String?,
      groupId: json['id_Group'] as int?,
      roleId: json['id_Role'] as int?,
      completedTrainingsCount: json['completedTrainingsCount'] as int? ?? 0,
      certificatesCount: json['certificatesCount'] as int? ?? 0,
      averageScore: json['averageScore'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstname': firstName,
      'name': lastName,
      'email': email,
      'role': role,
      'picturePath': picturePath,
      'city': city,
      'tel': phone,
      'id_Group': groupId,
      'id_Role': roleId,
      'completedTrainingsCount': completedTrainingsCount,
      'certificatesCount': certificatesCount,
      'averageScore': averageScore,
    };
  }
}