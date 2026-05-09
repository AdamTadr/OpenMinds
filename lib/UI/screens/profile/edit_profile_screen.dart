import 'package:flutter/material.dart';

import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/data/mock_user_data.dart';
import 'package:open_minds/data/models/user_model.dart';
import 'package:open_minds/UI/widgets/profile/profile_avatar.dart';
import 'package:open_minds/UI/widgets/profile/profile_save_button.dart';
import 'package:open_minds/UI/widgets/profile/profile_text_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final MockUserData _mockUserData = const MockUserData();

  late final UserModel _user;

  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _cityController;

  @override
  void initState() {
    super.initState();

    _user = _mockUserData.getCurrentUser();

    _firstNameController = TextEditingController(text: _user.firstName);
    _lastNameController = TextEditingController(text: _user.lastName);
    _emailController = TextEditingController(text: _user.email);
    _phoneController = TextEditingController(text: _user.phone);
    _cityController = TextEditingController(text: _user.city);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cityController.dispose();

    super.dispose();
  }

  void _saveProfile() {
    final updatedUser = _user.copyWith(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      city: _cityController.text.trim(),
    );

    // Pour une future intégration API :
    // envoyer updatedUser.toJson() vers le service utilisateur.

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        content: Text(
          'Profil de ${updatedUser.firstName} ${updatedUser.lastName} sauvegardé.',
          style: const TextStyle(
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  void _goBack() {
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 32,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: InkWell(
                  onTap: _goBack,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                    ),
                    child: const Icon(
                      Icons.chevron_left,
                      color: AppColors.white,
                      size: 34,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              ProfileAvatar(initials: _user.initials),

              const SizedBox(height: 26),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Modifier l’image',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 31,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(
                    Icons.edit_outlined,
                    color: AppColors.textPrimary,
                    size: 34,
                  ),
                ],
              ),

              const SizedBox(height: 34),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textPrimary.withOpacity(0.18),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ProfileTextField(
                      label: 'Prénom',
                      controller: _firstNameController,
                    ),
                    const SizedBox(height: 28),

                    ProfileTextField(
                      label: 'Nom',
                      controller: _lastNameController,
                    ),
                    const SizedBox(height: 28),

                    ProfileTextField(
                      label: 'Adresse e-mail',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 28),

                    ProfileTextField(
                      label: 'Téléphone',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 28),

                    ProfileTextField(
                      label: 'Ville',
                      controller: _cityController,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 44),

              ProfileSaveButton(
                onPressed: _saveProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
