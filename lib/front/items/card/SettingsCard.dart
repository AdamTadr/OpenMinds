import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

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
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _buildItem(
            icon: Icons.person_outline,
            title: 'Informations personnelles',
            subtitle: email,
            onTap: onPersonalInformationTap,
          ),
          Divider(height: 1, color: Colors.grey.shade100, indent: 60),
          _buildItem(
            icon: Icons.lock_outline,
            title: 'Mot de passe',
            onTap: onPasswordTap,
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFE1F5FE),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF0288D1), size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            )
          : null,
      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}
