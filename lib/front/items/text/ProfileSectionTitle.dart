import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class ProfileSectionTitle extends StatelessWidget {
  final String title;

  const ProfileSectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: AppColors.textHint,
        letterSpacing: 1.1,
      ),
    );
  }
}
