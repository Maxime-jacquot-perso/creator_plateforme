import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:creator_platform/presentation/widgets/app_bar_with_menu.dart';

class AgencyDashboardScreen extends StatelessWidget {
  const AgencyDashboardScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWithMenu(
        title: 'Dashboard Agence',
      ),
      endDrawer: AppBarWithMenu.buildDrawer(context),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: 0,
            onDestinationSelected: (index) {
              switch (index) {
                case 0:
                  context.go('/agency-dashboard');
                  break;
                case 1:
                  context.go('/agency-dashboard/analytics');
                  break;
                case 2:
                  context.go('/agency-dashboard/monetization');
                  break;
              }
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.business),
                label: Text('Accueil'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.analytics),
                label: Text('Analytics'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.payments),
                label: Text('Monétisation'),
              ),
            ],
          ),
          const Expanded(
            child: Center(
              child: Text('Dashboard Agence - Vue d\'ensemble'),
            ),
          ),
        ],
      ),
    );
  }
}

