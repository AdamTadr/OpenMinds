import 'package:flutter/material.dart';

import '../../../../data/password_repository.dart';
import '../../../../domain/change_password_usecase.dart';

/// États possibles de la page changement de mot de passe.
enum PasswordChangeStatus { idle, loading, success, error }

/// Controller (ChangeNotifier) — aucune dépendance UI directe.
/// Orchestre le use case et expose l'état à la vue.
class ChangePasswordController extends ChangeNotifier {
  final ChangePasswordUseCase _useCase;

  ChangePasswordController(this._useCase);

  // ── État ──────────────────────────────────────────────────
  PasswordChangeStatus _status = PasswordChangeStatus.idle;
  String _errorMessage = '';

  // Contrôleurs de texte exposés pour les champs du formulaire
  final currentPasswordCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  // Visibilité des mots de passe (toggle œil)
  bool _showCurrent = false;
  bool _showNew = false;
  bool _showConfirm = false;

  // ── Getters ───────────────────────────────────────────────
  PasswordChangeStatus get status => _status;

  String get errorMessage => _errorMessage;

  bool get isLoading => _status == PasswordChangeStatus.loading;

  bool get showCurrent => _showCurrent;

  bool get showNew => _showNew;

  bool get showConfirm => _showConfirm;

  // ── Actions ───────────────────────────────────────────────

  void toggleShowCurrent() {
    _showCurrent = !_showCurrent;
    notifyListeners();
  }

  void toggleShowNew() {
    _showNew = !_showNew;
    notifyListeners();
  }

  void toggleShowConfirm() {
    _showConfirm = !_showConfirm;
    notifyListeners();
  }

  /// Soumission du formulaire.
  /// Retourne un message de succès ou d'erreur destiné au SnackBar.
  Future<String?> submit() async {
    _setStatus(PasswordChangeStatus.loading);

    try {
      await _useCase.execute(
        currentPassword: currentPasswordCtrl.text,
        newPassword: newPasswordCtrl.text,
        confirmPassword: confirmPasswordCtrl.text,
      );

      _setStatus(PasswordChangeStatus.success);
      _clearFields();
      return null; // pas d'erreur
    } on PasswordMismatchException catch (e) {
      return _handleError(e.toString());
    } on SamePasswordException catch (e) {
      return _handleError(e.toString());
    } on WeakPasswordException catch (e) {
      return _handleError(e.toString());
    } on WrongPasswordException catch (e) {
      return _handleError(e.toString());
    } on ServerException catch (e) {
      return _handleError(e.toString());
    } catch (_) {
      return _handleError('Une erreur inattendue s\'est produite.');
    }
  }

  // ── Helpers privés ────────────────────────────────────────

  void _setStatus(PasswordChangeStatus s) {
    _status = s;
    notifyListeners();
  }

  String _handleError(String message) {
    _errorMessage = message;
    _setStatus(PasswordChangeStatus.error);
    return message;
  }

  void _clearFields() {
    currentPasswordCtrl.clear();
    newPasswordCtrl.clear();
    confirmPasswordCtrl.clear();
  }

  @override
  void dispose() {
    currentPasswordCtrl.dispose();
    newPasswordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    super.dispose();
  }
}
