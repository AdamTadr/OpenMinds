import 'package:flutter/material.dart';
import 'package:open_minds/data/controller/EtatFormationsController.dart';
import 'package:open_minds/front/items/list/EtatGeneralView.dart';
import 'package:open_minds/front/items/list/EtatDetailedView.dart';

class EtatFormationsScreen extends StatefulWidget {
  const EtatFormationsScreen({super.key});

  @override
  State<EtatFormationsScreen> createState() => EtatFormationsScreenState();
}

class EtatFormationsScreenState extends State<EtatFormationsScreen> {
  final EtatFormationsController _controller = EtatFormationsController();
  
  // null = vue générale, 'formations' = voir toutes les formations, 'sessions' = voir toutes les sessions
  String? _viewingAllType;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _controller.loadData();
    if (mounted) setState(() {});
  }

  void refresh() {
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: _controller.isLoading
            ? const Center(child: CircularProgressIndicator(color: Color(0xFF3B5BDB)))
            : RefreshIndicator(
                onRefresh: _loadData,
                child: _viewingAllType == null 
                    ? EtatGeneralView(
                        controller: _controller,
                        onSeeAllFormations: () => setState(() => _viewingAllType = 'formations'),
                        onSeeAllSessions: () => setState(() => _viewingAllType = 'sessions'),
                      )
                    : EtatDetailedView(
                        viewingAllType: _viewingAllType,
                        controller: _controller,
                        onBack: () => setState(() => _viewingAllType = null),
                      ),
              ),
      ),
    );
  }
}
