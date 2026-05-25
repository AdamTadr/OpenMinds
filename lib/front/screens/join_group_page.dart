import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/front/items/text/Heading.dart';
import 'package:open_minds/front/items/text/FieldLabel.dart';
import 'package:open_minds/front/items/button/PrimaryButton.dart';
import 'package:open_minds/front/items/form/SearchField.dart';
import 'package:open_minds/front/items/form/GroupOption.dart';
import 'package:open_minds/data/models/group_data.dart';
import 'package:open_minds/data/controller/JoinGroupController.dart';

class JoinGroupPage extends StatefulWidget {
  const JoinGroupPage({super.key});

  @override
  State<JoinGroupPage> createState() => _JoinGroupPageState();
}

class _JoinGroupPageState extends State<JoinGroupPage> {
  List<GroupData> _allGroups = [];
  List<GroupData> _filteredGroups = [];
  GroupData? _selectedGroup;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  Future<void> _loadGroups() async {
    final groups = await JoinGroupController.getAvailableGroups();
    setState(() {
      _allGroups = groups;
      _filteredGroups = groups;
      _isLoading = false;
    });
  }

  void _filterList(String query) {
    setState(() {
      _filteredGroups = _allGroups
          .where((group) => group.label.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Heading("Rejoindre un groupe"),

              const SizedBox(height: 30),

              const FieldLabel("Rechercher"),
              const SizedBox(height: 8),

              SearchField(
                hintText: "Nom de l'association...",
                onChanged: _filterList,
              ),

              const SizedBox(height: 25),

              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _filteredGroups.isEmpty
                        ? const Center(child: Text("Aucun groupe trouvé"))
                        : ListView.builder(
                            itemCount: _filteredGroups.length,
                            itemBuilder: (context, index) {
                              final group = _filteredGroups[index];
                              return GroupOption(
                                label: group.label,
                                selected: _selectedGroup?.id == group.id,
                                onTap: () {
                                  setState(() {
                                    _selectedGroup = group;
                                  });
                                },
                              );
                            },
                          ),
              ),

              const SizedBox(height: 20),

              primary_button(
                text: "Valider",
                color: AppColors.primary,
                onPressed: () => JoinGroupController.handleJoinGroup(context, _selectedGroup),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
