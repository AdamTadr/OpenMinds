import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/models/menu_entry.dart';
import 'package:open_minds/front/creer_formation_content.dart';
import 'package:open_minds/front/editer_section_content.dart';
import 'package:open_minds/front/items/common/ScreenLabel.dart';
import 'package:open_minds/front/items/list/MenuEntryTile.dart';
import 'package:open_minds/screens/gestion_session_page.dart';
import 'package:open_minds/screens/fiche_presence_page.dart';
import 'package:open_minds/screens/mes_sessions_page.dart';
import 'package:open_minds/screens/statistiques_page.dart';

class TestWidget extends StatelessWidget {
  const TestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final menuEntries = [
      const MenuEntry(
        title: 'Gestion de session',
        subtitle: 'Liste d\'appel — Formateur',
        icon: Icons.checklist_rounded,
        color: Color(0xFF3B5BDB),
        page: GestionSessionPage(),
      ),
      const MenuEntry(
        title: 'Fiche de présence',
        subtitle: 'Marquer présent/absent — Formateur',
        icon: Icons.person_pin_rounded,
        color: Color(0xFF10B981),
        page: FichePresencePage(),
      ),
      const MenuEntry(
        title: 'Mes Sessions',
        subtitle: 'Liste des sessions — Formateur',
        icon: Icons.event_note_rounded,
        color: Color(0xFFF59E0B),
        page: MesSessionsPage(),
      ),
      const MenuEntry(
        title: 'Statistiques',
        subtitle: 'Tableau de bord global — Admin',
        icon: Icons.bar_chart_rounded,
        color: Color(0xFF8B5CF6),
        page: StatistiquesPage(),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          '🧪 OpenMinds Test Lab',
          style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenLabel('Navigation vers les pages'),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: menuEntries.map((entry) => MenuEntryTile(
                    entry: entry,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => entry.page),
                    ),
                  )).toList(),
                ),
              ),
              const Divider(height: 32, thickness: 2, color: AppColors.border),
              const ScreenLabel('Widget 1 – Créer une formation'),
              const CreerFormationContent(),
              const Divider(height: 32, thickness: 2, color: AppColors.border),
              const ScreenLabel('Widget 2 – Éditeur de section'),
              const EditerSectionContent(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
