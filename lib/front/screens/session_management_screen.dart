import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/SessionManagementController.dart';
import 'package:open_minds/data/models/session_data.dart';
import 'package:open_minds/front/items/card/SessionCard.dart';
import 'package:open_minds/front/items/list/ParticipantCallTile.dart';
import 'package:open_minds/front/items/navigation/BackHeader.dart';
import 'package:open_minds/front/screens/participant_presence_screen.dart';

class SessionManagementScreen extends StatefulWidget {
  final SessionData session;

  const SessionManagementScreen({super.key, required this.session});

  @override
  State<SessionManagementScreen> createState() => _SessionManagementScreenState();
}

class _SessionManagementScreenState extends State<SessionManagementScreen> {
  late SessionManagementController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SessionManagementController(widget.session.id);
    _controller.loadParticipants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: BackHeader(
                title: "Gestion de session",
                onBack: () => Navigator.pop(context),
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: _controller,
                builder: (context, _) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SessionCard(session: widget.session),
                        const SizedBox(height: 32),
                        const Text(
                          "Liste d'appel",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF374151),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildSearchBar(),
                        const SizedBox(height: 20),
                        if (_controller.isLoading)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(40.0),
                              child: CircularProgressIndicator(color: AppColors.primary),
                            ),
                          )
                        else if (_controller.filteredParticipants.isEmpty)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(40.0),
                              child: Text(
                                "Aucun participant trouvé",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                          )
                        else
                          ..._controller.filteredParticipants.map(
                            (p) => ParticipantCallTile(
                              participant: p,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ParticipantPresenceScreen(
                                      participant: p,
                                      onValidate: (status, note) {
                                        _controller.updatePresence(p.id, status, note);
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: _controller.setSearchQuery,
      decoration: InputDecoration(
        hintText: "Rechercher un participant...",
        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
        prefixIcon: const Icon(Icons.search, color: Color(0xFF9CA3AF)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}
