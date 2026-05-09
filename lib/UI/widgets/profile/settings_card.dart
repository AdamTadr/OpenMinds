import 'package:flutter/material.dart';

import '../../../color/AppColors.darts.dart';
import 'settings_item.dart';

class SettingsCard extends StatelessWidget {
  final String email;
  final VoidCallback onPersonalInformationTap;
  final VoidCallback onPasswordTap;

  const SettingsCard({
    super.key,
    required this.email,
    required this.onPersonalInformationTap,
    required this.onPasswordTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.14),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          SettingsItem(
            icon: Icons.person_outline,
            title: 'Informations personnelles',
            subtitle: email,
            onTap: onPersonalInformationTap,
          ),
          const Divider(
            height: 1,
            thickness: 1,
            color: AppColors.border,
          ),
          SettingsItem(
            icon: Icons.lock_outline,
            title: 'Mot de passe',
            onTap: onPasswordTap,
          ),
        ],
      ),
    );
  }
}