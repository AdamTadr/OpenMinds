import 'package:flutter/material.dart';

import '../../../color/AppColors.darts.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    // ── Récupération de l'argument ─────────────────────────────────────────
    // Adapte ici si le projet utilise GoRouter (extra) ou AutoRoute (args).
    return SafeArea(
      top: false,
      child: Container(
        height: 88,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(28),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimary.withOpacity(0.10),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            _NavigationItem(
              index: 0,
              currentIndex: currentIndex,
              icon: Icons.menu_book_outlined,
              label: 'Menu',
              onTap: onItemSelected,
            ),
            _NavigationItem(
              index: 1,
              currentIndex: currentIndex,
              icon: Icons.assignment_turned_in_outlined,
              label: 'Formations',
              onTap: onItemSelected,
            ),
            _NavigationItem(
              index: 2,
              currentIndex: currentIndex,
              icon: Icons.person_outline,
              label: 'Paramètres',
              onTap: onItemSelected,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final IconData icon;
  final String label;
  final ValueChanged<int> onTap;

  const _NavigationItem({
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  bool get isSelected => index == currentIndex;

  @override
  Widget build(BuildContext context) {
    final itemColor = isSelected ? AppColors.primary : AppColors.textHint;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: itemColor,
              size: 31,
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                color: itemColor,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}