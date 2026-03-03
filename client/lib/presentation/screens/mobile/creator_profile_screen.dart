import 'package:flutter/material.dart';

class CreatorProfileScreen extends StatelessWidget {
  final String creatorId;
  
  const CreatorProfileScreen({super.key, required this.creatorId});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: Center(
        child: Text('Profil du créateur: $creatorId'),
      ),
    );
  }
}

