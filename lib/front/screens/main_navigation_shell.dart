import 'package:flutter/material.dart';
import 'package:open_minds/data/models/nav_item_data.dart';
import 'package:open_minds/data/models/user.dart';
import 'package:open_minds/front/items/navigation/BottomNav.dart';
import 'package:open_minds/front/screens/profile_screen.dart';
import 'package:open_minds/front/screens/etat_formations.dart';
import 'package:open_minds/front/screens/menu_catalogue_screen.dart';
import 'package:open_minds/front/screens/statistiques_page.dart';
import 'package:open_minds/front/screens/creer_formation.dart';
import 'package:open_minds/front/screens/modifier_formation_list.dart';
import 'package:open_minds/front/screens/mes_sessions_page.dart';

final GlobalKey<EtatFormationsScreenState> etatKey = GlobalKey<EtatFormationsScreenState>();

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  static _MainNavigationShellState? of(BuildContext context) {
    return context.findAncestorStateOfType<_MainNavigationShellState>();
  }

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  // On définit tous les onglets disponibles dans le système
  final List<NavItemData> _allTabs = [
    const NavItemData(
      label: 'Catalogue',
      icon: Icons.menu_book_outlined,
      page: MenuCatalogueScreen(),
    ),
    const NavItemData(
      label: 'Stats',
      icon: Icons.bar_chart_outlined,
      page: StatistiquesPage(),
    ),
    NavItemData(
      label: 'Formations',
      icon: Icons.assignment_turned_in_outlined,
      page: EtatFormationsScreen(key: etatKey),
    ),
    const NavItemData(
      label: 'Sessions',
      icon: Icons.calendar_today_outlined,
      page: MesSessionsPage(),
    ),
    const NavItemData(
      label: 'Créer',
      icon: Icons.add_circle_outline,
      page: CreerFormationScreen(),
    ),
    const NavItemData(
      label: 'Modifier',
      icon: Icons.edit_note_outlined,
      page: ModifierFormationListScreen(),
    ),
    const NavItemData(
      label: 'Profil',
      icon: Icons.person_outline,
      page: ProfileScreen(),
    ),
  ];

  // Calcule dynamiquement les onglets à afficher selon l'utilisateur connecté
  List<NavItemData> get _filteredTabs {
    final user = User.currentUser;
    
    // Debug pour voir ce que l'app reçoit réellement
    print("DEBUG: User Role: ${user?.role}, RoleID: ${user?.roleId}, IsAdmin: ${user?.isAdmin}");

    if (user == null) {
      return [_allTabs[0], _allTabs[6]]; // Catalogue et Profil si non connecté
    }

    if (user.isAdmin) {
      return _allTabs; // Admin a accès à TOUT
    } else if (user.isFormateur) {
      return [
        _allTabs[3], // Sessions
        _allTabs[5], // Modifier
        _allTabs[6], // Profil
      ];
    } else {
      // Bénévole (ou défaut)
      return [
        _allTabs[0], // Catalogue
        _allTabs[2], // Formations
        _allTabs[6], // Profil
      ];
    }
  }

  void setTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void refreshAll() {
    etatKey.currentState?.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = _filteredTabs;

    // Sécurité : si le nombre d'onglets change, on réinitialise l'index si nécessaire
    if (_currentIndex >= tabs.length) {
      _currentIndex = 0;
    }

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: tabs.map((t) => t.page).toList(),
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        items: tabs,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
