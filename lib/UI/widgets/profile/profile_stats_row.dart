import 'package:flutter/material.dart';

// import '../../../data/models/user_profile_model.dart';
import 'profile_stat_card.dart';
import '../../../data/user.dart';


class ProfileStatsRow extends StatelessWidget {
  final User user;

  const ProfileStatsRow({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ProfileStatCard(
            value: user.completedTrainingsCount.toString(),
            label: 'formations',
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: ProfileStatCard(
            value: user.certificatesCount.toString(),
            label: 'certificats',
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: ProfileStatCard(
            value: user.averageScoreLabel,
            label: 'score moyen',
          ),
        ),
      ],
    );
  }
}