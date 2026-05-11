import 'package:flutter/material.dart';

class FormateurData {
  final String initiales;
  final String nom;
  final String expertise;
  final Color couleur;

  const FormateurData({
    required this.initiales,
    required this.nom,
    this.expertise = '',
    required this.couleur,
  });
}
