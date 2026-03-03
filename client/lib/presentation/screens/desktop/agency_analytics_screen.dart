import 'package:flutter/material.dart';

class AgencyAnalyticsScreen extends StatelessWidget {
  const AgencyAnalyticsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics Agence')),
      body: const Center(
        child: Text('Statistiques consolidées de l\'agence'),
      ),
    );
  }
}

