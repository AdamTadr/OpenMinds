import 'package:flutter/material.dart';
import 'screens/gestion_session_page.dart';
import 'screens/fiche_presence_page.dart';
import 'screens/mes_sessions_page.dart';
import 'screens/statistiques_page.dart';

void main() {
  runApp(const MonApp());
}

class MonApp extends StatelessWidget {
  const MonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OpenMinds',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const TestMenuPage(),
    );
  }
}

class TestMenuPage extends StatelessWidget {
  const TestMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      {
        'title': 'Gestion de session',
        'subtitle': 'Liste d\'appel — Formateur',
        'icon': Icons.checklist_rounded,
        'color': const Color(0xFF3B5BDB),
        'page': const GestionSessionPage(),
      },
      {
        'title': 'Fiche de présence',
        'subtitle': 'Marquer présent/absent — Formateur',
        'icon': Icons.person_pin_rounded,
        'color': const Color(0xFF10B981),
        'page': const FichePresencePage(),
      },
      {
        'title': 'Mes Sessions',
        'subtitle': 'Liste des sessions — Formateur',
        'icon': Icons.event_note_rounded,
        'color': const Color(0xFFF59E0B),
        'page': const MesSessionsPage(),
      },
      {
        'title': 'Statistiques',
        'subtitle': 'Tableau de bord global — Admin',
        'icon': Icons.bar_chart_rounded,
        'color': const Color(0xFF8B5CF6),
        'page': const StatistiquesPage(),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5FA),
        elevation: 0,
        title: const Text(
          '🧪 Test — OpenMinds',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 20,
            color: Color(0xFF1A1A2E),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pages.length,
        itemBuilder: (context, i) {
          final item = pages[i];
          final color = item['color'] as Color;
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => item['page'] as Widget),
            ),
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(item['icon'] as IconData, color: color, size: 26),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item['subtitle'] as String,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: color),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}