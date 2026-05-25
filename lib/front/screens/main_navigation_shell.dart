import 'package:flutter/material.dart';
import 'package:open_minds/data/models/nav_item_data.dart';
import 'package:open_minds/front/items/navigation/BottomNav.dart';
import 'package:open_minds/front/screens/etat_formations.dart';
import 'package:open_minds/front/screens/creer_formation.dart';
import 'package:open_minds/front/screens/statistiques_page.dart';
import 'package:open_minds/front/screens/mes_sessions_page.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  final List<NavItemData> _tabs = [
    const NavItemData(label: 'Accueil', icon: Icons.home_rounded, page: EtatFormationsScreen()),
    const NavItemData(label: 'Stats', icon: Icons.bar_chart_rounded, page: StatistiquesPage()),
    const NavItemData(label: 'Créer', icon: Icons.add_box_rounded, page: CreerFormationScreen()),
    const NavItemData(label: 'Sessions', icon: Icons.event_note_rounded, page: MesSessionsPage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack( // Garde l'état des pages
        index: _currentIndex,
        children: _tabs.map((t) => t.page).toList(),
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        items: _tabs,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
