import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/front/items/common/avatar.dart';

class DisponibleItem extends StatelessWidget {
  final FormateurData formateur;
  final VoidCallback onAjouter;
  const DisponibleItem({super.key, required this.formateur, required this.onAjouter});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(children: [
      Avatar(
        initiales: formateur.initiales, 
        couleur: formateur.couleur,
        picturePath: formateur.picturePath,
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(formateur.nom, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary, fontSize: 14)),
          Text(formateur.expertise, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ]),
      ),
      GestureDetector(
        onTap: onAjouter,
        child: Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          child: const Icon(Icons.add, color: AppColors.white, size: 18),
        ),
      ),
    ]),
  );
}
