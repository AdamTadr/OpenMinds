import 'package:shared_preferences/shared_preferences.dart';

class User {
  final int     id;
  final String  name;
  final String  firstname;
  final String  email;
  final String  token;
  final String  tel;
  final String  city;
  final String? picturePath;
  final int?    idGroup;
  final int?    roleId;
  final String  role;

  // Statistiques de progression
  final int followedCoursesCount;
  final int completedTrainingsCount;
  final int certificatesCount;
  final int averageScore;

  static User? currentUser;

  User({
    required this.id,
    required this.name,
    required this.firstname,
    required this.email,
    required this.token,
    this.tel          = '',
    this.city         = '',
    this.picturePath,
    this.idGroup,
    this.roleId,
    this.role         = '',
    this.followedCoursesCount    = 0,
    this.completedTrainingsCount = 0,
    this.certificatesCount       = 0,
    this.averageScore            = 0,
  });

  String get fullName => '$firstname $name';

  String get initials {
    final f = firstname.isNotEmpty ? firstname[0].toUpperCase() : '';
    final n = name.isNotEmpty      ? name[0].toUpperCase()      : '';
    return '$f$n';
  }

  String get averageScoreLabel => '$averageScore%';

  /// Rôles : 1 - Bénévole, 2 - Formateur, 3 - Admin
  bool get isAdmin {
    if (roleId == 3) return true;
    final r = role.toLowerCase().trim();
    return r.contains('admin') || r == '3';
  }
  
  bool get isFormateur {
    if (roleId == 2) return true;
    final r = role.toLowerCase().trim();
    return r.contains('formateur') || r.contains('instructor') || r == '2';
  }

  bool get isBenevole {
    if (isAdmin || isFormateur) return false;
    if (roleId == 1) return true;
    final r = role.toLowerCase().trim();
    return r.contains('béné') || r.contains('bene') || r.contains('volunteer') || r == '1' || r.isEmpty;
  }

  factory User.fromJson(Map<String, dynamic> json, String token) {
    // Lecture flexible du groupe (id_Group, id_group, groupId, group_id)
    final dynamic rawGroupId = json['id_Group'] ?? json['id_group'] ?? json['groupId'] ?? json['group_id'];
    final int? groupVal = rawGroupId != null 
        ? (int.tryParse(rawGroupId.toString()) ?? double.tryParse(rawGroupId.toString())?.toInt())
        : null;

    // Lecture ultra-flexible de l'ID de rôle (id_Role, id_role, role_id, roleId)
    final dynamic rawRoleId = json['id_Role'] ?? json['id_role'] ?? json['role_id'] ?? json['roleId'];
    int? rId;
    if (rawRoleId != null) {
      rId = int.tryParse(rawRoleId.toString()) ?? double.tryParse(rawRoleId.toString())?.toInt();
    }

    return User(
      id:        int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name:      json['name']      ?? json['nom']      ?? '',
      firstname: json['firstname'] ?? json['prenom']   ?? '',
      email:     json['email']     ?? '',
      token:     token,
      tel:       json['tel']       ?? json['phone']    ?? '',
      city:      json['city']      ?? '',
      picturePath: json['picturePath'] as String?,
      idGroup:   groupVal,
      roleId:    rId,
      role:      json['roleName']  ?? json['role']     ?? '',
      followedCoursesCount:    json['followedCoursesCount']    as int? ?? 0,
      completedTrainingsCount: json['completedTrainingsCount'] as int? ?? 0,
      certificatesCount:       json['certificatesCount']       as int? ?? 0,
      averageScore:            json['averageScore']            as int? ?? 0,
    );
  }

  Map<String, String> toProfileJson() {
    return {
      'name':      name,
      'firstname': firstname,
      'email':     email,
      'tel':       tel,
      'city':      city,
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'id':                      id,
      'name':                    name,
      'firstname':               firstname,
      'email':                   email,
      'tel':                     tel,
      'city':                    city,
      'picturePath':             picturePath,
      'id_Group':                idGroup,
      'id_Role':                 roleId,
      'role':                    role,
      'followedCoursesCount':    followedCoursesCount,
      'completedTrainingsCount': completedTrainingsCount,
      'certificatesCount':       certificatesCount,
      'averageScore':            averageScore,
    };
  }

  User copyWith({
    String? name,
    String? firstname,
    String? email,
    String? tel,
    String? city,
    String? picturePath,
    String? role,
    int?    idGroup,
    int?    roleId,
    int?    followedCoursesCount,
    int?    completedTrainingsCount,
    int?    certificatesCount,
    int?    averageScore,
  }) {
    return User(
      id:                      this.id,
      token:                   this.token,
      name:                    name                    ?? this.name,
      firstname:               firstname               ?? this.firstname,
      email:                   email                   ?? this.email,
      tel:                     tel                     ?? this.tel,
      city:                    city                    ?? this.city,
      picturePath:             picturePath             ?? this.picturePath,
      idGroup:                 idGroup                 ?? this.idGroup,
      roleId:                  roleId                  ?? this.roleId,
      role:                    role                    ?? this.role,
      followedCoursesCount:    followedCoursesCount    ?? this.followedCoursesCount,
      completedTrainingsCount: completedTrainingsCount ?? this.completedTrainingsCount,
      certificatesCount:       certificatesCount       ?? this.certificatesCount,
      averageScore:            averageScore            ?? this.averageScore,
    );
  }

  static Future<void> saveToken(String? token) async {
    if (token == null || token.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_token', token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_token');
  }

  static Future<void> logout() async {
    currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_token');
  }
}
