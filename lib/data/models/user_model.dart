class UserModel {
  final int? id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String city;

  UserModel({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.city,
  });

  /// Initiales calculées à partir de firstname et name
  String get initials {
    final f = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final l = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$f$l';
  }

  /// Mapping BD/API → Flutter
  /// BD : firstname, name, email, tel, city
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id:        json['id'] as int?,
      firstName: json['firstname'] ?? '',
      lastName:  json['name']      ?? '',
      email:     json['email']     ?? '',
      phone:     json['tel']       ?? '',
      city:      json['city']      ?? '',
    );
  }

  /// Mapping Flutter → BD/API
  Map<String, dynamic> toJson() {
    return {
      'firstname': firstName,
      'name':      lastName,
      'email':     email,
      'tel':       phone,
      'city':      city,
    };
  }

  UserModel copyWith({
    int?    id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? city,
  }) {
    return UserModel(
      id:        id        ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName:  lastName  ?? this.lastName,
      email:     email     ?? this.email,
      phone:     phone     ?? this.phone,
      city:      city      ?? this.city,
    );
  }
}