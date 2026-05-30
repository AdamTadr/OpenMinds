import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/user.dart';
import 'package:open_minds/front/items/common/avatar.dart';

class ProfileHeader extends StatelessWidget {
  final User user;

  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF8AB6D6), width: 1),
          ),
          child: Avatar(
            initiales: user.initials,
            couleur: AppColors.primary,
            picturePath: user.picturePath,
            size: 118,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          user.fullName,
          style: const TextStyle(
            color: Color(0xFF555555),
            fontSize: 32,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          user.role.isNotEmpty ? user.role : 'Bénévole',
          style: const TextStyle(
            color: Color(0xFF555555),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
