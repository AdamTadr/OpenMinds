class User {
  final int id;
  final String name;
  final String firstname;
  final String email;

  static User? currentUser;

  User({required this.id, required this.name, required this.firstname, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: int.parse(json['id'].toString()),
      name: json['nom'],
      firstname: json['prenom'],
      email: json['email'],
    );
  }

  // Méthode pour déconnecter proprement
  static void logout() {
    currentUser = null;
  }
}