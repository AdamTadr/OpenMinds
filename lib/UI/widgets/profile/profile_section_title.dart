import 'package:flutter/material.dart';

import '../../../color/AppColors.darts.dart';

class ProfileSectionTitle extends StatelessWidget {
  final String title;

  const ProfileSectionTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 17,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
      ),
    );
  }
}