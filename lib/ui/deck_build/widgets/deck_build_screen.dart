import 'package:flutter/material.dart';

class DeckBuildScreen extends StatelessWidget {
  const DeckBuildScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Build Deck')),
      body: const Center(child: Text('Deck Build Screen')),
    );
  }
}
