import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/formateur_data.dart';
import 'package:open_minds/data/models/section_data.dart';
import 'package:open_minds/data/enums/section_type.dart';
import 'package:open_minds/front/items/list/AssigneItem.dart';
import 'package:open_minds/front/items/badge/BadgeCount.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';
import 'package:open_minds/front/items/button/DashedButton.dart';
import 'package:open_minds/front/items/form/DateTimeBox.dart';
import 'package:open_minds/front/items/list/DisponibleItem.dart';
import 'package:open_minds/front/items/form/DropdownField.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/list/SectionItem.dart';
import 'package:open_minds/front/items/text/UpperLabel.dart';

class CreerFormationContent extends StatefulWidget {
  const CreerFormationContent({super.key});

  @override
  State<CreerFormationContent> createState() => _CreerFormationContentState();
}

class _CreerFormationContentState extends State<CreerFormationContent> {
  final _titreController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _format = 'Hybride (En ligne + Présentiel)';

  final List<FormateurData> _assignes = [
    const FormateurData(initiales: 'ML', nom: 'Marie Lambert', couleur: AppColors.primary),
  ];

  final List<FormateurData> _disponibles = [
    const FormateurData(initiales: 'TD', nom: 'Thomas Dubois', expertise: 'Expertise Générale', couleur: Color(0xFF4CAF50)),
    const FormateurData(initiales: 'JL', nom: 'Julie Leroy',   expertise: 'Expertise Générale', couleur: Color(0xFF9C27B0)),
    const FormateurData(initiales: 'PM', nom: 'Paul Martin',   expertise: 'Expertise Générale', couleur: Color(0xFFFF9800)),
  ];

  final List<SectionData> _sections = [
    const SectionData(titre: "Chapitre 1 : Posture de l'a...", type: SectionType.texte),
    const SectionData(titre: 'Vidéo explicative : Les bo...',  type: SectionType.video),
    const SectionData(titre: 'Quiz d\'évaluation final',        type: SectionType.quiz),
  ];

  @override
  void dispose() {
    _titreController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _ajouterFormateur(FormateurData f) => setState(() {
    _disponibles.remove(f);
    _assignes.add(f);
  });

  void _retirerFormateur(FormateurData f) => setState(() {
    _assignes.remove(f);
    _disponibles.add(f);
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Créer une formation',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          _sectionHeader('INFORMATIONS GÉNÉRALES'),
          const SizedBox(height: 12),
          _infoGeneralesCard(),
          const SizedBox(height: 24),

          _sectionHeader('PROGRAMMATION DES SESSIONS'),
          const SizedBox(height: 12),
          _sessionCard(),
          const SizedBox(height: 12),
          DashedButton(label: '+ Ajouter une session', onTap: () {}),
          const SizedBox(height: 24),

          _sectionHeader('STRUCTURE DE LA FORMATION'),
          const SizedBox(height: 12),
          _structureCard(),
          const SizedBox(height: 12),
          DashedButton(label: '+ Ajouter une section', onTap: () {}),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) => Text(
    title,
    style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.1),
  );

  Widget _infoGeneralesCard() => CustomCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel('Titre de la formation *'),
        const SizedBox(height: 6),
        InputField(controller: _titreController, hint: 'Ex: Accueil des nouveaux bénévoles'),
        const SizedBox(height: 16),
        const FieldLabel('Format de la formation'),
        const SizedBox(height: 6),
        DropdownField(
          value: _format,
          items: const ['Hybride (En ligne + Présentiel)', 'En ligne', 'Présentiel'],
          onChanged: (v) => setState(() => _format = v!),
        ),
        const SizedBox(height: 16),
        const FieldLabel('Description courte'),
        const SizedBox(height: 6),
        const InputField(hint: 'Objectifs et résumé de la formation...', maxLines: 4),
      ],
    ),
  );

  Widget _sessionCard() => CustomCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('Session #1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const UpperLabel('DATE'),
        const SizedBox(height: 6),
        const DateTimeBox(value: '15/05/2026', icon: Icons.calendar_today_outlined),
        const SizedBox(height: 12),
        Row(
          children: const [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                UpperLabel('DÉBUT'),
                SizedBox(height: 6),
                DateTimeBox(value: '09:00', icon: Icons.access_time),
              ]),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                UpperLabel('FIN'),
                SizedBox(height: 6),
                DateTimeBox(value: '12:00', icon: Icons.access_time),
              ]),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(children: [
          const UpperLabel('FORMATEURS ASSIGNÉS'),
          const SizedBox(width: 8),
          BadgeCount(count: _assignes.length, color: AppColors.primary, bg: AppColors.primaryLight),
        ]),
        const SizedBox(height: 10),
        ..._assignes.map((f) => AssigneItem(formateur: f, onRetirer: () => _retirerFormateur(f))),
        if (_disponibles.isNotEmpty) ...[
          const SizedBox(height: 12),
          const UpperLabel('AJOUTER UN FORMATEUR'),
          const SizedBox(height: 10),
          ..._disponibles.map((f) => DisponibleItem(formateur: f, onAjouter: () => _ajouterFormateur(f))),
        ],
      ],
    ),
  );

  Widget _structureCard() => CustomCard(
    padding: EdgeInsets.zero,
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            const UpperLabel('LISTE DES SECTIONS'),
            const Spacer(),
            BadgeCount(count: _sections.length, color: AppColors.textSecondary, bg: AppColors.surface, bordered: true),
          ]),
        ),
        const Divider(height: 1, color: AppColors.border),
        ...List.generate(_sections.length, (i) => Column(children: [
          SectionItem(section: _sections[i], onEdit: () {}, onDelete: () {}),
          if (i < _sections.length - 1) const Divider(height: 1, color: AppColors.border),
        ])),
      ],
    ),
  );
}
