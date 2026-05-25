import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/controller/EtatFormationsController.dart';
import 'package:open_minds/front/items/card/FormationCard.dart';
import 'package:open_minds/front/items/card/SessionParticipantCard.dart';

class EtatFormationsScreen extends StatefulWidget {
  const EtatFormationsScreen({super.key});

  @override
  State<EtatFormationsScreen> createState() => _EtatFormationsScreenState();
}

class _EtatFormationsScreenState extends State<EtatFormationsScreen> {
  final EtatFormationsController _controller = EtatFormationsController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _controller.loadData();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Plus de Scaffold ou de BottomNav ici, on est dans une vue du Shell
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_controller.isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }

    if (_controller.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48, color: AppColors.textHint),
            const SizedBox(height: 12),
            Text(_controller.errorMessage!, style: const TextStyle(color: AppColors.textSecondary)),
            TextButton(onPressed: _loadData, child: const Text('Réessayer')),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Où en êtes-vous ?', style: TextStyle(color: AppColors.primary, fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),
            _SectionTitle(title: 'Mes Formations'),
            const SizedBox(height: 12),
            ..._controller.formations.map((f) => FormationCard(title: f.title, status: f.status, duration: '', onTap: () {})),
            const SizedBox(height: 28),
            _SectionTitle(title: 'Mes Sessions'),
            const SizedBox(height: 12),
            ..._controller.sessions.map((s) => SessionParticipantCard(session: s, onTap: () {})),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});
  @override
  Widget build(BuildContext context) => Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold));
}
