import 'package:flutter/material.dart';

class FormateurData {
  final int? id;
  final String initiales;
  final String nom;
  final String expertise;
  final Color couleur;
  final int? idGroup; // Nouveau paramètre pour l'ID du groupe

  const FormateurData({
    this.id,
    required this.initiales,
    required this.nom,
    this.expertise = '',
    required this.couleur,
    this.idGroup,
  });

  factory FormateurData.fromJson(Map<String, dynamic> json) {
    final firstname = (json['firstname'] as String? ?? '');
    final name = (json['name'] as String? ?? '');
    final initiales = '${firstname.isNotEmpty ? firstname[0] : ''}${name.isNotEmpty ? name[0] : ''}'.toUpperCase();

    final int? idVal = json['id'] != null ? int.tryParse(json['id'].toString()) : null;
    // On récupère id_group depuis le JSON (nommé id_Group ou id_group selon votre DB)
    final int? groupVal = json['id_Group'] != null 
        ? int.tryParse(json['id_Group'].toString()) 
        : (json['id_group'] != null ? int.tryParse(json['id_group'].toString()) : null);

    const colors = [
      Color(0xFF3B5BDB),
      Color(0xFF10B981),
      Color(0xFFF59E0B),
      Color(0xFF8B5CF6),
      Color(0xFFEF4444),
      Color(0xFF4CAF50),
    ];
    final colorIndex = (idVal ?? 0) % colors.length;

    return FormateurData(
      id: idVal,
      initiales: initiales,
      nom: '$firstname $name'.trim(),
      expertise: json['city'] as String? ?? 'Expertise Générale',
      couleur: colors[colorIndex],
      idGroup: groupVal,
    );
  }
}
