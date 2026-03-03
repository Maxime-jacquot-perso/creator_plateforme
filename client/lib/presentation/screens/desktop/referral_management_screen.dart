import 'package:flutter/material.dart';

class ReferralManagementScreen extends StatelessWidget {
  const ReferralManagementScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestion du parrainage')),
      body: const Center(
        child: Text('Code de parrainage et commissions'),
      ),
    );
  }
}

