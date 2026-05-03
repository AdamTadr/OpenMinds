import 'package:flutter/material.dart';
import 'package:open_minds/items/button/PrimaryButton.dart';

import 'color/AppColors.darts.dart';

class TestWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Défilement Horizontal'),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            primary_button(text: "test test !", color: AppColors.primary, onPressed: () =>
            {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Connexion en cours..."),
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              )
            }),

            // Les autres obj :


          ],
        ),
      ),
    );
  }
}