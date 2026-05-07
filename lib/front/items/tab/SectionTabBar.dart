import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';

enum SectionTab { lecture, video, quiz }

class SectionTabBar extends StatelessWidget {
  final SectionTab selectedTab;
  final ValueChanged<SectionTab> onTabChanged;

  const SectionTabBar({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Row(
        children: [
          _TabItem(
            label: 'Lecture',
            isSelected: selectedTab == SectionTab.lecture,
            onTap: () => onTabChanged(SectionTab.lecture),
          ),
          _TabItem(
            label: 'Vidéo',
            isSelected: selectedTab == SectionTab.video,
            onTap: () => onTabChanged(SectionTab.video),
          ),
          _TabItem(
            label: 'Quiz',
            isSelected: selectedTab == SectionTab.quiz,
            onTap: () => onTabChanged(SectionTab.quiz),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
