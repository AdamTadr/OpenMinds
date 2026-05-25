import 'package:flutter/material.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/form/DropdownField.dart';

class InfoGeneralesFormCard extends StatelessWidget {
  final TextEditingController titreController;
  final TextEditingController descriptionController;
  final String format;
  final List<String> formatItems;
  final Function(String?) onFormatChanged;

  const InfoGeneralesFormCard({
    super.key,
    required this.titreController,
    required this.descriptionController,
    required this.format,
    this.formatItems = const [
      'Hybride (En ligne + Présentiel)',
      'En ligne',
      'Présentiel',
    ],
    required this.onFormatChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FieldLabel('Titre de la formation *'),
          const SizedBox(height: 6),
          InputField(
            controller: titreController,
            hint: 'Ex: Accueil des nouveaux bénévoles',
          ),
          const SizedBox(height: 16),
          const FieldLabel('Format de la formation'),
          const SizedBox(height: 6),
          DropdownField(
            value: format,
            items: formatItems,
            onChanged: onFormatChanged,
          ),
          const SizedBox(height: 16),
          const FieldLabel('Description courte'),
          const SizedBox(height: 6),
          InputField(
            controller: descriptionController,
            hint: 'Objectifs et résumé de la formation...',
            maxLines: 4,
          ),
        ],
      ),
    );
  }
}
