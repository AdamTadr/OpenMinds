import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/api/catalogue_service.dart';
import 'package:open_minds/data/models/catalogue_formation_data.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/front/items/session/ParticipationFormatCard.dart';
import 'package:open_minds/front/items/session/SessionDateCard.dart';
import 'package:open_minds/front/items/common/AppToast.dart';

class ChoisirSessionPage extends StatefulWidget {
  final CatalogueFormationData formation;

  const ChoisirSessionPage({super.key, required this.formation});

  @override
  State<ChoisirSessionPage> createState() => _ChoisirSessionPageState();
}

class _ChoisirSessionPageState extends State<ChoisirSessionPage> {
  bool _isLoading = true;
  List<SessionData> _allSessions = [];
  bool _isOnlineSelected = false;
  SessionData? _selectedSession;

  @override
  void initState() {
    super.initState();
    _fetchSessions();
  }

  Future<void> _fetchSessions() async {
    print("🔍 [UI] Chargement des sessions pour la formation : ${widget.formation.title}");
    final sessions = await CatalogueService.getSessionsForCourse(widget.formation.id);
    
    print("📊 [UI] ${sessions.length} sessions reçues du service.");
    
    if (mounted) {
      setState(() {
        _allSessions = sessions;
        _isLoading = false;
      });
    }
  }

  List<SessionData> get _filteredSessions {
    return _allSessions.where((s) => s.isOnline == _isOnlineSelected).toList();
  }

  Future<void> _submitInscription() async {
    if (_selectedSession == null) return;

    print("👆 [UI] Tentative d'inscription à la session ID : ${_selectedSession!.id}");
    final success = await CatalogueService.sInscrire(_selectedSession!.id);
    
    if (!mounted) return;

    if (success) {
      print("✅ [UI] Inscription confirmée !");
      AppToast.show(context, "Inscription réussie !", color: AppColors.success);
      Navigator.pop(context);
    } else {
      print("❌ [UI] Échec de l'inscription.");
      AppToast.show(context, "Erreur lors de l'inscription.", color: AppColors.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.sessionBeige,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.sessionBlue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.chevron_left, color: AppColors.white, size: 28),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Choisir votre session',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: AppColors.sessionDarkBlue,
                          ),
                        ),
                        Text(
                          widget.formation.title,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.sessionGrey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.sessionBlue))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          const Text(
                            'Format de participation',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.sessionDarkBlue,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ParticipationFormatCard(
                            title: "En présentiel",
                            subtitle: "Sur site",
                            icon: Icons.apartment,
                            isSelected: !_isOnlineSelected,
                            onTap: () => setState(() {
                              _isOnlineSelected = false;
                              _selectedSession = null;
                            }),
                          ),
                          ParticipationFormatCard(
                            title: "En ligne",
                            subtitle: "Visio-conférence",
                            icon: Icons.laptop_mac,
                            isSelected: _isOnlineSelected,
                            onTap: () => setState(() {
                              _isOnlineSelected = true;
                              _selectedSession = null;
                            }),
                          ),
                          const SizedBox(height: 32),
                          Text(
                            'Dates Disponibles (${_filteredSessions.length})',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.sessionDarkBlue,
                            ),
                          ),
                          const SizedBox(height: 16),
                          if (_filteredSessions.isEmpty)
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 40),
                                child: Text(
                                  "Aucune session disponible pour ce format.",
                                  style: TextStyle(color: AppColors.textSecondary),
                                ),
                              ),
                            )
                          else
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 0.85,
                              ),
                              itemCount: _filteredSessions.length,
                              itemBuilder: (context, index) {
                                final session = _filteredSessions[index];
                                return SessionDateCard(
                                  session: session,
                                  isSelected: _selectedSession == session,
                                  onTap: () => setState(() => _selectedSession = session),
                                );
                              },
                            ),
                          const SizedBox(height: 40),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: _selectedSession != null ? _submitInscription : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.sessionBlue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                                disabledBackgroundColor: AppColors.sessionBlue.withOpacity(0.5),
                              ),
                              child: const Text(
                                "M'inscrire",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
