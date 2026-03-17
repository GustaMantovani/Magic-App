import 'package:flutter/material.dart';
import 'package:magic/domain/models/deck.dart';
import 'package:magic/domain/models/deck_card.dart';

class DeckViewViewModel extends ChangeNotifier {
  final Deck deck;

  DeckViewViewModel(this.deck);

  String get deckName => deck.name;

  int get totalCards => deck.cards.fold(0, (sum, c) => sum + c.quantity);

  int get uniqueCards => deck.cards.length;

  Map<String, List<DeckCard>> get cardsByType {
    final Map<String, List<DeckCard>> grouped = {};
    for (final deckCard in deck.cards) {
      final type = deckCard.card.typeLine.split('—').first.trim();
      grouped.putIfAbsent(type, () => []).add(deckCard);
    }
    return Map.fromEntries(
      grouped.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
  }
}
