import 'package:flutter/material.dart';

class AgencyMonetizationScreen extends StatelessWidget {
  const AgencyMonetizationScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monétisation Agence')),
      body: const Center(
        child: Text('Répartition des revenus entre créateurs et agence'),
      ),
    );
  }
}

