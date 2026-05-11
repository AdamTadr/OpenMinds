import 'package:flutter/material.dart';
import 'package:open_minds/UI/widgets/profile/profile_avatar.dart';
import 'package:open_minds/UI/widgets/profile/profile_save_button.dart';
import 'package:open_minds/UI/widgets/profile/profile_text_field.dart';
import 'package:open_minds/data/models/user_model.dart';

import '../../../data/user_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // ---------------------------------------------------------------
  // Services et état
  // ---------------------------------------------------------------
  final UserService _userService = UserService();

  // TODO : remplacer par l'id de l'utilisateur connecté
  final int _currentUserId = 1;

  UserModel? _user;
  bool _isLoading = true;
  bool _isSaving = false;

  // ---------------------------------------------------------------
  // Contrôleurs de formulaire
  // ---------------------------------------------------------------
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();

  // ---------------------------------------------------------------
  // Cycle de vie
  // ---------------------------------------------------------------
  @override
  void initState() {
    super.initState();
    _loadProfile();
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

  // ---------------------------------------------------------------
  // Chargement du profil depuis l'API
  // ---------------------------------------------------------------
  Future<void> _loadProfile() async {
    setState(() => _isLoading = true);
    try {
      // Chargement du profil depuis l'API
      final user = await _userService.getUserProfile(_currentUserId);

      setState(() {
        _user = user;
        _firstNameController.text = user.firstName;
        _lastNameController.text = user.lastName;
        _emailController.text = user.email;
        _phoneController.text = user.phone;
        _cityController.text = user.city;
      });
    } catch (e) {
      _showSnackBar(
        'Erreur lors du chargement : ${e.toString()}',
        isError: true,
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // ---------------------------------------------------------------
  // Sauvegarde du profil vers l'API
  // ---------------------------------------------------------------
  Future<void> _saveProfile() async {
    if (_user == null) return;

    setState(() => _isSaving = true);
    try {
      final updatedUser = _user!.copyWith(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        city: _cityController.text.trim(),
      );

      // Sauvegarde du profil vers l'API
      final savedUser = await _userService.updateUserProfile(
        _currentUserId,
        updatedUser,
      );

      setState(() => _user = savedUser);
      _showSnackBar('Profil mis à jour avec succès !');
    } catch (e) {
      _showSnackBar(
        'Erreur lors de la sauvegarde : ${e.toString()}',
        isError: true,
      );
    } finally {
      setState(() => _isSaving = false);
    }
  }

  // ---------------------------------------------------------------
  // Utilitaires UI
  // ---------------------------------------------------------------
  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ---------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier mon profil')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Avatar avec initiales — inchangé
                  ProfileAvatar(initials: _user?.initials ?? ''),
                  const SizedBox(height: 24),

                  // Champs du formulaire — widgets inchangés
                  ProfileTextField(
                    controller: _firstNameController,
                    label: 'Prénom',
                  ),
                  ProfileTextField(
                    controller: _lastNameController,
                    label: 'Nom',
                  ),
                  ProfileTextField(
                    controller: _emailController,
                    label: 'Email',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  ProfileTextField(
                    controller: _phoneController,
                    label: 'Téléphone',
                    keyboardType: TextInputType.phone,
                  ),
                  ProfileTextField(controller: _cityController, label: 'Ville'),
                  const SizedBox(height: 32),

                  // Bouton de sauvegarde — widget inchangé
                  ProfileSaveButton(
                    onPressed: _isSaving
                        ? () {} // bouton inactif visuellement
                        : () {
                            _saveProfile();
                          }, // VoidCallback non-nullable
                  ),
                ],
              ),
            ),
    );
  }
}
