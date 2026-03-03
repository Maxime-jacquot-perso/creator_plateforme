import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:creator_platform/presentation/widgets/app_bar_with_menu.dart';
import 'package:creator_platform/presentation/screens/mobile/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _onNavItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // SearchScreen a sa propre AppBar, donc on ne l'affiche pas pour l'index 1
    final showAppBar = _currentIndex != 1;

    return Scaffold(
      appBar: showAppBar
          ? AppBarWithMenu(
              title: 'Creator Platform',
              showSearch: false,
              showMenu: _currentIndex == 3, // Menu burger uniquement sur profil
            )
          : null,
      endDrawer:
          _currentIndex == 3 ? AppBarWithMenu.buildDrawer(context) : null,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          // Accueil (index 0)
          const Center(
            child: Text('Feed des créateurs'),
          ),
          // Recherche/Découverte (index 1) - a sa propre AppBar
          const SearchScreen(),
          // Abonnements (index 2)
          const Center(
            child: Text('Mes abonnements'),
          ),
          // Profil (index 3)
          const Center(
            child: Text('Mon profil'),
          ),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        items: <Widget>[
          Icon(
            _currentIndex == 0 ? Icons.home : Icons.home_rounded,
            size: 30,
            color: _currentIndex == 0
                ? Colors.white
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          Icon(
            _currentIndex == 1 ? Icons.search : Icons.search_rounded,
            size: 30,
            color: _currentIndex == 1
                ? Colors.white
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          Icon(
            _currentIndex == 2
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            size: 30,
            color: _currentIndex == 2
                ? Colors.white
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          Icon(
            _currentIndex == 3
                ? Icons.person_rounded
                : Icons.person_outline_rounded,
            size: 30,
            color: _currentIndex == 3
                ? Colors.white
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
        color: Theme.of(context).colorScheme.surfaceVariant,
        buttonBackgroundColor: Theme.of(context).colorScheme.primary,
        backgroundColor: Theme.of(context).colorScheme.surface,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 600),
        onTap: _onNavItemTapped,
        letIndexChange: (index) => true,
      ),
    );
  }
}
