import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.darts.dart';
import 'package:open_minds/front/creer_formation_content.dart';
import 'package:open_minds/front/editer_section_content.dart';
import 'package:open_minds/front/items/common/ScreenLabel.dart';

// ══════════════════════════════════════════════════════════════════════════════
// TestWidget – affiche les deux écrans à la suite en scroll vertical
// ══════════════════════════════════════════════════════════════════════════════

class TestWidget extends StatelessWidget {
  const TestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              ScreenLabel('Widget 1 – Créer une formation'),
              CreerFormationContent(),
              Divider(height: 32, thickness: 2, color: AppColors.border),
              ScreenLabel('Widget 2 – Éditeur de section'),
              EditerSectionContent(),
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Écran 1 : Créer une formation
// ══════════════════════════════════════════════════════════════════════════════

class CreerFormationScreen extends StatelessWidget {
  const CreerFormationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: const SingleChildScrollView(
        child: CreerFormationContent(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined),      activeIcon: Icon(Icons.home),      label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined),  activeIcon: Icon(Icons.bar_chart), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined),  activeIcon: Icon(Icons.menu_book), label: 'Cours'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outlined),     activeIcon: Icon(Icons.people),    label: 'Sessions'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline),      activeIcon: Icon(Icons.person),    label: 'Profil'),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Écran 2 : Éditeur de section
// ══════════════════════════════════════════════════════════════════════════════

class EditerSectionScreen extends StatelessWidget {
  const EditerSectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back_ios_new, color: AppColors.white, size: 16),
            ),
          ),
        ),
        title: const Text(
          'Éditeur de section',
          style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: const SingleChildScrollView(
        child: EditerSectionContent(),
      ),
    );
  }
}
