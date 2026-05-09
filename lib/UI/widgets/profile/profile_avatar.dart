import 'package:flutter/material.dart';

import '../../../color/AppColors.darts.dart';

class ProfileAvatar extends StatelessWidget {
  final String initials;

  const ProfileAvatar({
    super.key,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 132,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary,
        border: Border.all(
          color: AppColors.primaryLight,
          width: 8,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 46,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}