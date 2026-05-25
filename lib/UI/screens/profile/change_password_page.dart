import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

import 'package:open_minds/data/password_repository.dart';
import 'package:open_minds/domain/change_password_usecase.dart';
import 'package:open_minds/UI/screens/profile/change_password_controller.dart';
import 'package:open_minds/UI/widgets/password_field.dart';

/// Page "Changer le mot de passe" — présentation uniquement.
/// Toute logique métier est dans [ChangePasswordController] / [ChangePasswordUseCase].
class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  // Assemblage des dépendances ici (pas d'injection framework pour rester
  // minimaliste et académique — à remplacer par un Provider/GetIt en prod).
  late final ChangePasswordController _controller = ChangePasswordController(
    ChangePasswordUseCase(PasswordRepositoryHttp()),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ── Soumission ─────────────────────────────────────────────
  Future<void> _onSubmit() async {
    final errorMsg = await _controller.submit();

    if (!mounted) return;

    if (errorMsg != null) {
      // Cas erreur — SnackBar rouge
      _showSnackBar(
        message: errorMsg,
        isError: true,
      );
    } else {
      // Cas succès — SnackBar vert + retour arrière
      _showSnackBar(
        message: 'Mot de passe modifié avec succès !',
        isError: false,
      );
      // Délai pour laisser le temps à l'utilisateur de lire le message
      await Future.delayed(const Duration(milliseconds: 1200));
      if (mounted) Navigator.of(context).pop();
    }
  }

  void _showSnackBar({required String message, required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: AppColors.white,
              size: 18,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── En-tête ──────────────────────────────────
                  _buildHeader(context),
                  const SizedBox(height: 32),

                  // ── Carte formulaire ─────────────────────────
                  _buildFormCard(),
                  const SizedBox(height: 28),

                  // ── Bouton principal ─────────────────────────
                  _buildSubmitButton(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ── Widgets privés ─────────────────────────────────────────

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        // Bouton retour — cercle bleu + icône chevron
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.chevron_left,
              color: AppColors.white,
              size: 24,
            ),
          ),
        ),
        const SizedBox(width: 14),

        // Titre
        Expanded(
          child: Text(
            'Changer votre mot\nde passe',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark,
              height: 1.25,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Champ 1 : mot de passe actuel
          PasswordField(
            label: 'Mot de passe actuel',
            controller: _controller.currentPasswordCtrl,
            obscureText: !_controller.showCurrent,
            onToggleVisibility: _controller.toggleShowCurrent,
          ),
          const SizedBox(height: 20),

          // Champ 2 : nouveau mot de passe
          PasswordField(
            label: 'Nouveau mot de passe',
            controller: _controller.newPasswordCtrl,
            obscureText: !_controller.showNew,
            onToggleVisibility: _controller.toggleShowNew,
          ),
          const SizedBox(height: 20),

          // Champ 3 : confirmation
          PasswordField(
            label: 'Confirmer le nouveau mot de passe',
            controller: _controller.confirmPasswordCtrl,
            obscureText: !_controller.showConfirm,
            onToggleVisibility: _controller.toggleShowConfirm,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _controller.isLoading ? null : _onSubmit,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: _controller.isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.white,
                ),
              )
            : const Text(
                'Enregistrer les modifications',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
      ),
    );
  }
}
