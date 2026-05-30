import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/session_data.dart';

class SessionDateCard extends StatelessWidget {
  final SessionData session;
  final bool isSelected;
  final VoidCallback onTap;

  const SessionDateCard({
    super.key,
    required this.session,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Parsing simplistic for the design mockup
    final day = session.date.split(' ').first;
    final monthYear = session.date.split(' ').sublist(1).join(' ');
    final placesRestantes = session.total - session.inscrits;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.sessionSelected : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              day,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppColors.sessionDarkBlue,
                fontFamily: 'Serif', 
              ),
            ),
            Text(
              monthYear,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.sessionDarkBlue,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.sessionYellow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$placesRestantes places',
                style: const TextStyle(
                  color: AppColors.sessionBrown,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              session.time,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
