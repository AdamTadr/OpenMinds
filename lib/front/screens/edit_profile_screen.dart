import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/EditProfileController.dart';
import 'package:open_minds/front/items/common/AppToast.dart';
import 'package:open_minds/front/items/profile/profile_avatar.dart';
import 'package:open_minds/front/items/profile/profile_text_field.dart';
import 'package:open_minds/front/items/profile/profile_save_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final EditProfileController _controller = EditProfileController();

  @override
  void initState() {
    super.initState();
    _controller.loadProfile(
      onError: (error) => AppToast.show(context, error),
      onSuccess: () {},
      onNotify: () => setState(() {}),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveProfile() {
    _controller.saveProfile(
      onError: (error) => AppToast.show(context, error),
      onSuccess: () {
        AppToast.show(context, 'Profil mis à jour avec succès !', color: AppColors.success);
        Navigator.pop(context);
      },
      onNotify: () => setState(() {}),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F2F0),
      body: SafeArea(
        child: _controller.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  children: [
                    // Back Button
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Color(0xFF5295C3),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.chevron_left, color: Colors.white),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 10),
                    
                    // Avatar centered
                    ProfileAvatar(
                      initials: _controller.user?.initials ?? '',
                      radius: 65,
                      imageFile: _controller.pickedImage,
                      imageUrl: _controller.user?.picturePath,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // "Modifier l'image" Label with pencil icon
                    GestureDetector(
                      onTap: () => _controller.pickNewImage(() => setState(() {})),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Modifier l'image",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF444444),
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.edit_outlined, size: 28, color: Colors.black),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // Form Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          ProfileTextField(
                            label: 'Prénom',
                            controller: _controller.firstNameController,
                          ),
                          ProfileTextField(
                            label: 'Nom',
                            controller: _controller.lastNameController,
                          ),
                          ProfileTextField(
                            label: 'Adresse e-mail',
                            controller: _controller.emailController,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          ProfileTextField(
                            label: 'Téléphone',
                            controller: _controller.phoneController,
                            keyboardType: TextInputType.phone,
                          ),
                          ProfileTextField(
                            label: 'Ville',
                            controller: _controller.cityController,
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Save Button
                    ProfileSaveButton(
                      onPressed: _saveProfile,
                      isLoading: _controller.isSaving,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
      ),
    );
  }
}
