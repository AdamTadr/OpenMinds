import 'package:flutter/material.dart';

class FormateurData {
  final int? id;
  final String initiales;
  final String nom;
  final String expertise;
  final Color couleur;

  const FormateurData({
    this.id,
    required this.initiales,
    required this.nom,
    this.expertise = '',
    required this.couleur,
  });

  factory FormateurData.fromJson(Map<String, dynamic> json) {
    final firstname = (json['firstname'] as String? ?? '');
    final name = (json['name'] as String? ?? '');
    final initiales = '${firstname.isNotEmpty ? firstname[0] : ''}${name.isNotEmpty ? name[0] : ''}'.toUpperCase();

    // Couleur déterministe selon l'id pour éviter le gris par défaut
    const colors = [
      Color(0xFF3B5BDB),
      Color(0xFF10B981),
      Color(0xFFF59E0B),
      Color(0xFF8B5CF6),
      Color(0xFFEF4444),
      Color(0xFF4CAF50),
    ];
    final colorIndex = (json['id'] as int? ?? 0) % colors.length;

    return FormateurData(
      id: json['id'] as int?,
      initiales: initiales,
      nom: '$firstname $name'.trim(),
      expertise: json['city'] as String? ?? 'Expertise Générale',
      couleur: colors[colorIndex],
    );
  }
}