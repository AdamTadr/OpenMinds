import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import '../../../data/models/user.dart';

class ProfileStatsRow extends StatelessWidget {
  final User user;

  const ProfileStatsRow({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 1. Formations suivies (followedCoursesCount)
        Expanded(child: _buildStatCard(user.followedCoursesCount.toString(), 'formations')),
        const SizedBox(width: 8),
        // 2. Formations réussies (completedTrainingsCount)
        Expanded(child: _buildStatCard(user.completedTrainingsCount.toString(), 'réussies')),
        const SizedBox(width: 8),
        // 3. Certificats obtenus (certificatesCount)
        Expanded(child: _buildStatCard(user.certificatesCount.toString(), 'certificats')),
        const SizedBox(width: 8),
        // 4. Score moyen (averageScore)
        Expanded(child: _buildStatCard('${user.averageScore}%', 'moyenne')),
      ],
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
