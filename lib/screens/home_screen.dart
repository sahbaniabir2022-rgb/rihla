import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favoris_model.dart';
import 'favoris_screen.dart';
// import de votre écran qui affiche la liste des destinations
// (avec le filtre), par exemple :
// import 'destinations_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final nombre = context.watch<FavorisModel>().nombre;

    return Scaffold(
      appBar: AppBar(title: const Text('Rihla')),
      body: switch (_index) {
        0 => const DestinationsScreen(), // VOTRE écran actuel (liste + filtre)
        1 => const FavorisScreen(),
        _ => const SizedBox.shrink(),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Voyages',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: nombre > 0,
              label: Text('$nombre'),
              child: const Icon(Icons.favorite_border),
            ),
            selectedIcon: Badge(
              isLabelVisible: nombre > 0,
              label: Text('$nombre'),
              child: const Icon(Icons.favorite),
            ),
            label: 'Favoris',
          ),
        ],
      ),
    );
  }
}