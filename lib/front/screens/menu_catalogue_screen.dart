import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/api/catalogue_service.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/front/items/card/CatalogueCard.dart';
import 'package:open_minds/front/items/form/SearchField.dart';
import 'package:open_minds/front/screens/choisir_session_page.dart';

class MenuCatalogueScreen extends StatefulWidget {
  const MenuCatalogueScreen({super.key});

  @override
  State<MenuCatalogueScreen> createState() => _MenuCatalogueScreenState();
}

class _MenuCatalogueScreenState extends State<MenuCatalogueScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<CatalogueFormationData> _allFormations = [];
  List<CatalogueFormationData> _filteredFormations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchCatalogue();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchCatalogue() async {
    setState(() => _isLoading = true);
    print("📡 [CATALOGUE] Chargement initial du catalogue...");
    final data = await CatalogueService.getCatalogue();
    print("✅ [CATALOGUE] ${data.length} formations reçues au total.");
    setState(() {
      _allFormations = data;
      _filteredFormations = data;
      _isLoading = false;
    });
  }

  void _filterFormations(String query) {
    setState(() {
      _filteredFormations = _allFormations
          .where((f) =>
              f.title.toLowerCase().contains(query.toLowerCase()) ||
              f.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _openSessionSelection(CatalogueFormationData formation) {
    print("🖱️ [CLICK] Clic sur 'M'inscrire' pour : ${formation.title} (ID: ${formation.id})");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChoisirSessionPage(formation: formation),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.sessionBlue))
            : RefreshIndicator(
                onRefresh: _fetchCatalogue,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Catalogue de Formations',
                        style: TextStyle(
                          color: AppColors.sessionDarkBlue,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SearchField(
                        controller: _searchController,
                        hintText: 'Rechercher une formation...',
                        onChanged: _filterFormations,
                      ),
                      const SizedBox(height: 32),
                      const Text(
                        'Formations disponibles',
                        style: TextStyle(
                          color: AppColors.sessionDarkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (_filteredFormations.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: 40),
                            child: Text(
                              'Aucune formation trouvée.',
                              style: TextStyle(color: Colors.grey, fontSize: 16),
                            ),
                          ),
                        )
                      else
                        ..._filteredFormations.map((f) => CatalogueCard(
                              formation: f,
                              onInscrire: () => _openSessionSelection(f),
                            )),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
