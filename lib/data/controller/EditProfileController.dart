import 'dart:io';
import 'package:flutter/material.dart';
import '../api/user_service.dart';
import '../api/photo_api.dart';
import '../models/user.dart';
import '../utils/image_utils.dart';

class EditProfileController {
  final UserService _userService = UserService();
  
  User? user;
  bool isLoading = true;
  bool isSaving = false;
  File? pickedImage;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
  }

  Future<void> pickNewImage(VoidCallback onNotify) async {
    final result = await ImageUtils.pickImage();
    if (result != null) {
      pickedImage = result['file'] as File;
      onNotify();
    }
  }

  Future<void> loadProfile({
    required Function(String error) onError,
    required VoidCallback onSuccess,
    required VoidCallback onNotify,
  }) async {
    isLoading = true;
    onNotify();

    final currentUser = User.currentUser;
    if (currentUser == null) {
      onError('Utilisateur non connecté');
      return;
    }

    try {
      user = await _userService.getUserProfile(currentUser.id);
      if (user != null) {
        firstNameController.text = user!.firstname;
        lastNameController.text = user!.name;
        emailController.text = user!.email;
        phoneController.text = user!.tel;
        cityController.text = user!.city;
      }
      onSuccess();
    } catch (e) {
      onError(e.toString());
    } finally {
      isLoading = false;
      onNotify();
    }
  }

  Future<void> saveProfile({
    required Function(String error) onError,
    required VoidCallback onSuccess,
    required VoidCallback onNotify,
  }) async {
    if (user == null) return;

    final currentUser = User.currentUser;
    if (currentUser == null) {
      onError('Utilisateur non connecté');
      return;
    }

    isSaving = true;
    onNotify();

    try {
      // 1. Upload image via PhotoApi if picked
      String? newPicturePath;
      if (pickedImage != null) {
        newPicturePath = await PhotoApi.uploadProfilePicture(currentUser.id, pickedImage!);
      }

      // 2. Update profile data
      final updatedUser = user!.copyWith(
        firstname: firstNameController.text.trim(),
        name: lastNameController.text.trim(),
        email: emailController.text.trim(),
        tel: phoneController.text.trim(),
        city: cityController.text.trim(),
        picturePath: newPicturePath ?? user!.picturePath,
      );

      final saved = await _userService.updateUserProfile(
        currentUser.id,
        updatedUser,
      );

      user = saved;
      User.currentUser = saved;
      onSuccess();
    } catch (e) {
      onError(e.toString());
    } finally {
      isSaving = false;
      onNotify();
    }
  }
}
