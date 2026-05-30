import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';

class ChapterTabs extends StatelessWidget {
  final int sectionCount;
  final int currentIndex;
  final Function(int) onTabSelected;
  final String Function(int) labelBuilder;

  const ChapterTabs({
    super.key,
    required this.sectionCount,
    required this.currentIndex,
    required this.onTabSelected,
    required this.labelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: List.generate(sectionCount, (index) {
          final isSelected = index == currentIndex;
          return GestureDetector(
            onTap: () => onTabSelected(index),
            child: Container(
              margin: const EdgeInsets.only(right: 24),
              padding: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? AppColors.sessionDarkBlue : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                labelBuilder(index),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w900 : FontWeight.w500,
                  color: isSelected ? AppColors.sessionDarkBlue : Colors.grey.shade400,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
