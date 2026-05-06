import '../../data/password_repository.dart';

/// Règles métier du changement de mot de passe.
/// Cette classe ne connaît ni Flutter ni l'UI.
class ChangePasswordUseCase {
  final PasswordRepository _repository;

  const ChangePasswordUseCase(this._repository);

  /// Lance la procédure de changement de mot de passe.
  ///
  /// Pré-conditions vérifiées ici (logique métier) :
  ///  - [newPassword] et [confirmPassword] doivent être identiques.
  ///  - [newPassword] doit respecter la politique de sécurité.
  ///  - [newPassword] ne peut pas être identique à [currentPassword].
  ///
  /// Lève [PasswordMismatchException], [WeakPasswordException],
  /// [SamePasswordException], [WrongPasswordException] ou [ServerException].
  Future<void> execute({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    // 1. Correspondance confirmation
    if (newPassword != confirmPassword) {
      throw const PasswordMismatchException();
    }

    // 2. Nouveau MDP ≠ ancien
    if (newPassword == currentPassword) {
      throw const SamePasswordException();
    }

    // 3. Politique de sécurité minimale
    _validateStrength(newPassword);

    // 4. Délégation au repository (vérification côté serveur + persistance)
    await _repository.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }

  /// Vérifie que le mot de passe est suffisamment fort.
  /// Règle : ≥ 8 caractères, au moins 1 majuscule, 1 chiffre, 1 spécial.
  void _validateStrength(String password) {
    if (password.length < 8) {
      throw const WeakPasswordException(
          'Le mot de passe doit contenir au moins 8 caractères.');
    }
    if (!password.contains(RegExp(r'[A-Z]'))) {
      throw const WeakPasswordException(
          'Le mot de passe doit contenir au moins une majuscule.');
    }
    if (!password.contains(RegExp(r'[0-9]'))) {
      throw const WeakPasswordException(
          'Le mot de passe doit contenir au moins un chiffre.');
    }
    if (!password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) {
      throw const WeakPasswordException(
          'Le mot de passe doit contenir au moins un caractère spécial.');
    }
  }
}

// ─────────────────────────────────────────────────────────────
// Exceptions métier propres au use case
// ─────────────────────────────────────────────────────────────

class PasswordMismatchException implements Exception {
  const PasswordMismatchException();
  @override
  String toString() => 'Les mots de passe ne correspondent pas.';
}

class SamePasswordException implements Exception {
  const SamePasswordException();
  @override
  String toString() =>
      'Le nouveau mot de passe doit être différent de l\'ancien.';
}

class WeakPasswordException implements Exception {
  final String message;
  const WeakPasswordException(this.message);
  @override
  String toString() => message;
}
