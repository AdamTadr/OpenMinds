import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/api/catalogue_service.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/data/models/user.dart';
import 'package:open_minds/data/utils/image_utils.dart';
import 'package:open_minds/front/screens/creer_formation.dart';

class ModifierFormationListScreen extends StatefulWidget {
  const ModifierFormationListScreen({super.key});

  @override
  State<ModifierFormationListScreen> createState() => _ModifierFormationListScreenState();
}

class _ModifierFormationListScreenState extends State<ModifierFormationListScreen> {
  List<CatalogueFormationData> _formations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // On s'assure que le chargement se fait après que l'écran soit prêt
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchFormations();
    });
  }

  Future<void> _fetchFormations() async {
    if (!mounted) return;

    // Petit délai de sécurité pour s'assurer que User.currentUser est bien propagé
    await Future.delayed(const Duration(milliseconds: 100));

    setState(() => _isLoading = true);
    
    print("🛠️ [MODIFIER LIST] Chargement des formations gérées...");
    print("👤 [MODIFIER LIST] User: ${User.currentUser?.email}, isAdmin: ${User.currentUser?.isAdmin}");

    try {
      final data = await CatalogueService.getResponsibleFormations();
      
      if (mounted) {
        setState(() {
          _formations = data;
          _isLoading = false;
        });
        print("✅ [MODIFIER LIST] ${data.length} formations trouvées.");
      }
    } catch (e) {
      print("🚨 [MODIFIER LIST] Erreur: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _editFormation(CatalogueFormationData f) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreerFormationScreen(formationToEdit: f),
      ),
    ).then((_) => _fetchFormations());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _fetchFormations,
          color: AppColors.sessionBlue,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Mes formations à gérer',
                  style: TextStyle(
                    color: AppColors.sessionDarkBlue,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Modifiez les contenus et les sessions de vos formations.',
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 32),
                
                if (_isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 60),
                      child: CircularProgressIndicator(color: AppColors.sessionBlue),
                    ),
                  )
                else if (_formations.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 60),
                      child: Text(
                        "Aucune formation à gérer pour le moment.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                  )
                else
                  ..._formations.map((f) => _buildFormationCard(f)),
                  
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormationCard(CatalogueFormationData f) {
    final String? imagePath = f.imagePath;
    final bool hasImage = imagePath != null && imagePath.isNotEmpty;
    final String fullImageUrl = ImageUtils.getFullUrl(imagePath);

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _editFormation(f),
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              child: hasImage
                  ? Image.network(
                      fullImageUrl,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
                    )
                  : _buildPlaceholder(),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          f.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.sessionDarkBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          f.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.sessionBlue.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit_outlined, color: AppColors.sessionBlue, size: 22),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: 150,
      width: double.infinity,
      color: const Color(0xFFF3F4F6),
      child: const Icon(Icons.image_outlined, color: Color(0xFFD1D5DB), size: 40),
    );
  }
}
