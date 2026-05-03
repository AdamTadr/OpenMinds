  import 'package:flutter/material.dart';

  import 'TestWidget.dart';

  void main() {
    runApp(const MonApp());
  }

  class MonApp extends StatefulWidget {
    const MonApp({super.key});

    @override
    State<MonApp> createState() => _MonAppState();
  }

  class _MonAppState extends State<MonApp> {
    final ValueNotifier<int> index = ValueNotifier(0);

    // On ne garde que TestWidget dans la liste des pages
    final pages = [TestWidget()];

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: 'OpenMinds',
        theme: ThemeData(
          primaryColor: Colors.white,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: Scaffold(
          body: ValueListenableBuilder(
            valueListenable: index,
            builder: (context, indexValue, _) {
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 150),
                transitionBuilder: (child, animation) {
                  final offsetAnimation = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(animation);

                  return SlideTransition(
                    position: offsetAnimation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: pages[indexValue],
              );
            },
          ),
          // Assure-toi que ton widget NavBar accepte bien le ValueNotifier
          // bottomNavigationBar: NavBar(index: index),
        ),
      );
    }
  }