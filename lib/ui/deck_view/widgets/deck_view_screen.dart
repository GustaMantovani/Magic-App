import 'package:flutter/material.dart';

class DeckViewScreen extends StatelessWidget {
  const DeckViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View Deck')),
      body: const Center(child: Text('Deck View Screen')),
    );
  }
}
