import 'package:flutter/material.dart';
import 'package:open_minds/data/api/password_repository.dart';
import 'package:open_minds/data/domain/change_password_usecase.dart';
import 'package:open_minds/front/screens/change_password_controller.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';

import '../../color/AppColors.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  late final ChangePasswordController _controller = ChangePasswordController(
    ChangePasswordUseCase(PasswordRepositoryHttp()),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    final errorMsg = await _controller.submit();

    if (!mounted) return;

    if (errorMsg != null) {
      AppToast.show(context, errorMsg);
    } else {
      AppToast.show(context, 'Mot de passe modifié avec succès !', color: AppColors.success);
      await Future.delayed(const Duration(milliseconds: 1200));
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('Changer le mot de passe'),
            backgroundColor: AppColors.white,
            foregroundColor: AppColors.textPrimary,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFormCard(),
                  const SizedBox(height: 32),
                  primary_button(
                    text: 'Enregistrer les modifications',
                    color: AppColors.primary,
                    onPressed: _onSubmit,
                    isLoading: _controller.isLoading,
                  ),
                ],
              ),
            ),
          ),
        );
      },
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
          const FieldLabel('Mot de passe actuel'),
          const SizedBox(height: 8),
          InputField(
            controller: _controller.currentPasswordCtrl,
            isPassword: true,
            hint: '••••••••',
          ),
          const SizedBox(height: 20),
          const FieldLabel('Nouveau mot de passe'),
          const SizedBox(height: 8),
          InputField(
            controller: _controller.newPasswordCtrl,
            isPassword: true,
            hint: '••••••••',
          ),
          const SizedBox(height: 20),
          const FieldLabel('Confirmer le nouveau mot de passe'),
          const SizedBox(height: 8),
          InputField(
            controller: _controller.confirmPasswordCtrl,
            isPassword: true,
            hint: '••••••••',
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
    );
  }
}
