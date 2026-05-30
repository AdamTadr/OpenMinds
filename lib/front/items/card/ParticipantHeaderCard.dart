import 'package:flutter/material.dart';
import 'package:open_minds/front/items/common/avatar.dart';

class ParticipantHeaderCard extends StatelessWidget {
  final String initials;
  final String name;
  final String role;
  final String registrationDate;
  final String? picturePath;

  const ParticipantHeaderCard({
    super.key,
    required this.initials,
    required this.name,
    required this.role,
    required this.registrationDate,
    this.picturePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Avatar(
            initiales: initials,
            couleur: const Color(0xFF3B5BDB),
            picturePath: picturePath,
            size: 80,
          ),
          const SizedBox(height: 14),
          Text(
            name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            role,
            style: const TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 4),
          Text(
            registrationDate,
            style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
          ),
        ],
      ),
    );
  }
}
