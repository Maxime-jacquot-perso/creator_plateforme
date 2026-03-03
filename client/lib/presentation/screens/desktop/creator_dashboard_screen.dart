import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/presentation/widgets/app_bar_with_menu.dart';

class CreatorDashboardScreen extends StatelessWidget {
  const CreatorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWithMenu(
        title: 'Dashboard Créateur',
      ),
      endDrawer: AppBarWithMenu.buildDrawer(context),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: 0,
            onDestinationSelected: (index) {
              switch (index) {
                case 0:
                  context.go('/creator-dashboard');
                  break;
                case 1:
                  context.go('/creator-dashboard/analytics');
                  break;
                case 2:
                  context.go('/creator-dashboard/content');
                  break;
                case 3:
                  context.go('/creator-dashboard/monetization');
                  break;
                case 4:
                  context.go('/creator-dashboard/referrals');
                  break;
              }
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard),
                label: Text('Accueil'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.analytics),
                label: Text('Analytics'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.photo_library),
                label: Text('Contenu'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.payments),
                label: Text('Monétisation'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people),
                label: Text('Parrainage'),
              ),
            ],
          ),
          const Expanded(
            child: Center(
              child: Text('Dashboard Créateur - Vue d\'ensemble'),
            ),
          ),
        ],
      ),
    );
  }
}
