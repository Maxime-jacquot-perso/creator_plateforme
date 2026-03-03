import 'package:flutter/material.dart';

class MonetizationScreen extends StatelessWidget {
  const MonetizationScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monétisation')),
      body: const Center(
        child: Text('Gestion des revenus et paiements'),
      ),
    );
  }
}

