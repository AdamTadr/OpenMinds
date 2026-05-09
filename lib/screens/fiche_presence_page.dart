import 'package:flutter/material.dart';
import 'package:open_minds/front/items/form/StatusOption.dart';
import 'package:open_minds/front/items/card/ParticipantHeaderCard.dart';
import 'package:open_minds/front/items/card/CustomCard.dart';
import 'package:open_minds/front/items/text/UpperLabel.dart';
import 'package:open_minds/front/items/form/InputField.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';

class FichePresencePage extends StatefulWidget {
  const FichePresencePage({super.key});

  @override
  State<FichePresencePage> createState() => _FichePresencePageState();
}

class _FichePresencePageState extends State<FichePresencePage> {
  String? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF3B5BDB)),
        title: const Text(
          'Fiche de présence',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const ParticipantHeaderCard(
              initials: 'ML',
              name: 'Marc Leblanc',
              role: 'Bénévole',
              registrationDate: 'Inscrit le 12 Avril 2026',
            ),
            const SizedBox(height: 20),
            CustomCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const UpperLabel('DÉFINIR LE STATUT'),
                  const SizedBox(height: 14),
                  StatusOption(
                    icon: Icons.check_circle_outline,
                    label: 'Marquer Présent',
                    color: const Color(0xFF10B981),
                    selected: _selectedStatus == 'present',
                    onTap: () => setState(() => _selectedStatus = 'present'),
                  ),
                  const SizedBox(height: 10),
                  StatusOption(
                    icon: Icons.cancel_outlined,
                    label: 'Marquer Absent',
                    color: const Color(0xFFEF4444),
                    selected: _selectedStatus == 'absent',
                    onTap: () => setState(() => _selectedStatus = 'absent'),
                  ),
                  const SizedBox(height: 10),
                  StatusOption(
                    icon: Icons.access_time,
                    label: 'En attente (Non défini)',
                    color: const Color(0xFFF59E0B),
                    selected: _selectedStatus == 'undefined',
                    onTap: () => setState(() => _selectedStatus = 'undefined'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CustomCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  UpperLabel('NOTE POUR LE FORMATEUR (OPTIONNEL)'),
                  SizedBox(height: 12),
                  InputField(
                    maxLines: 3,
                    hint: 'Ajouter une note (ex : absence prévue ou retard annoncé préalablement...)',
                  ),
                ],
              ),
            ),
            const Spacer(),
            primary_button(
              text: 'Valider et retourner à la liste',
              color: const Color(0xFF3B5BDB),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
