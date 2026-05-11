import 'package:shared_preferences/shared_preferences.dart';

class User {
  // -------------------------------------------------------
  // Champs identité (depuis User_ en BD)
  // -------------------------------------------------------
  final int     id;
  final String  name;        // BD : name
  final String  firstname;   // BD : firstname
  final String  email;
  final String  token;
  final String  tel;         // BD : tel
  final String  city;        // BD : city
  final String? picturePath; // BD : picturePath
  final int?    idGroup;     // BD : id_Group
  final int?    roleId;      // BD : id_Role

  // -------------------------------------------------------
  // Rôle (nom lisible : Bénévole, Formateur, Admin)
  // -------------------------------------------------------
  final String role;

  // -------------------------------------------------------
  // Statistiques de progression
  // -------------------------------------------------------
  final int completedTrainingsCount;
  final int certificatesCount;
  final int averageScore;

  // -------------------------------------------------------
  // Utilisateur connecté (singleton statique)
  // -------------------------------------------------------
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
    this.completedTrainingsCount = 0,
    this.certificatesCount       = 0,
    this.averageScore            = 0,
  });

  // -------------------------------------------------------
  // Getters calculés
  // -------------------------------------------------------

  /// "Alice Martin"
  String get fullName => '$firstname $name';

  /// "AM"
  String get initials {
    final f = firstname.isNotEmpty ? firstname[0].toUpperCase() : '';
    final n = name.isNotEmpty      ? name[0].toUpperCase()      : '';
    return '$f$n';
  }

  /// "87%"
  String get averageScoreLabel => '$averageScore%';

  // -------------------------------------------------------
  // Désérialisation — supporte les deux formats API
  // -------------------------------------------------------
  factory User.fromJson(Map<String, dynamic> json, String token) {
    return User(
      id:        int.tryParse(json['id'].toString()) ?? 0,
      name:      json['name']      ?? json['nom']      ?? '',
      firstname: json['firstname'] ?? json['prenom']   ?? '',
      email:     json['email']     ?? '',
      token:     token,
      tel:       json['tel']       ?? json['phone']    ?? '',
      city:      json['city']      ?? '',
      picturePath: json['picturePath'] as String?,
      idGroup:   json['id_Group']  != null
          ? int.tryParse(json['id_Group'].toString())
          : null,
      roleId:    json['id_Role']   != null
          ? int.tryParse(json['id_Role'].toString())
          : null,
      role:      json['roleName']  ?? json['role']     ?? '',
      completedTrainingsCount: json['completedTrainingsCount'] as int? ?? 0,
      certificatesCount:       json['certificatesCount']       as int? ?? 0,
      averageScore:            json['averageScore']            as int? ?? 0,
    );
  }

  // -------------------------------------------------------
  // Sérialisation
  // -------------------------------------------------------

  /// Envoi au backend pour mise à jour du profil
  Map<String, String> toProfileJson() {
    return {
      'name':      name,
      'firstname': firstname,
      'email':     email,
      'tel':       tel,
      'city':      city,
    };
  }

  /// Sérialisation complète (debug, logs)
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
      'completedTrainingsCount': completedTrainingsCount,
      'certificatesCount':       certificatesCount,
      'averageScore':            averageScore,
    };
  }

  // -------------------------------------------------------
  // Copie modifiée
  // -------------------------------------------------------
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
      completedTrainingsCount: completedTrainingsCount ?? this.completedTrainingsCount,
      certificatesCount:       certificatesCount       ?? this.certificatesCount,
      averageScore:            averageScore            ?? this.averageScore,
    );
  }

  // -------------------------------------------------------
  // Gestion du token (SharedPreferences)
  // -------------------------------------------------------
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

  // -------------------------------------------------------
  // Mode test — à supprimer avant production
  // -------------------------------------------------------
  static void activerModeTest() {
    currentUser = User(
      id:        1,
      name:      'Martin',
      firstname: 'Alice',
      email:     'alice.martin@test.com',
      token:     'token_alice_test_001',
      tel:       '+33 6 11 22 33 44',
      city:      'Paris',
      role:      'Bénévole',
      roleId:    1,
      completedTrainingsCount: 3,
      certificatesCount:       2,
      averageScore:            87,
    );
  }
}