import 'dart:async';

/// Interface du repository — l'implémentation HTTP remplacera le mock
/// sans toucher aux couches domain / presentation.
///
/// Correspond à la table User_ (champ passwordHash VARCHAR(255) dans le MCD).
abstract class PasswordRepository {
  /// [currentPassword]  : mot de passe actuel en clair (sera hashé côté serveur)
  /// [newPassword]      : nouveau mot de passe en clair
  ///
  /// Lève une [WrongPasswordException] si l'ancien MDP est incorrect.
  /// Lève une [ServerException] en cas d'erreur réseau/serveur.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });
}

// ─────────────────────────────────────────────────────────────
// Exceptions métier
// ─────────────────────────────────────────────────────────────

class WrongPasswordException implements Exception {
  const WrongPasswordException();
  @override
  String toString() => 'Mot de passe actuel incorrect.';
}

class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Erreur serveur.']);
  @override
  String toString() => message;
}

// ─────────────────────────────────────────────────────────────
// Implémentation MOCK — à remplacer par PasswordRepositoryHttp
// ─────────────────────────────────────────────────────────────

class PasswordRepositoryMock implements PasswordRepository {
  /// Mot de passe fictif hardcodé pour les tests du POC.
  static const String _fakeCurrentPassword = 'Password123!';

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    // Simule une latence réseau
    await Future.delayed(const Duration(milliseconds: 900));

    if (currentPassword != _fakeCurrentPassword) {
      throw const WrongPasswordException();
    }

    // TODO BACK — Remplacer par un appel HTTP :
    // PUT /api/users/{id}/password
    // Body : { "currentPasswordHash": hash(currentPassword),
    //          "newPasswordHash":     hash(newPassword) }
    // Header : Authorization: Bearer <token>

    // TODO SMTP (MailHog) — Déclencher ici un e-mail de confirmation
    // après un changement de mot de passe réussi :
    // await mailerService.sendPasswordChangedEmail(userEmail);
    // SMTP local MailHog : host=localhost, port=1025, no auth
  }
}
