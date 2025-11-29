import 'package:magic/domain/model/deck_card.dart';

class Deck {
  final String id;
  final String userId;
  final String name;
  final List<DeckCard> cards;

  const Deck({
    required this.id,
    required this.userId,
    required this.name,
    required this.cards,
  });

  ({bool valid, String? details}) get validation => _validate(name, cards);

  bool get isValid => validation.valid;

  static ({bool valid, String? details}) _validate(
    String name,
    List<DeckCard> cards,
  ) {
    if (name.trim().isEmpty) {
      return (valid: false, details: 'Deck name cannot be empty');
    }

    if (cards.isEmpty) {
      return (valid: false, details: 'Deck must have at least one card');
    }

    final totalCards = cards.fold<int>(0, (sum, card) => sum + card.quantity);
    if (totalCards < 60) {
      return (valid: false, details: 'Deck must have at least 60 cards');
    }

    if (totalCards > 100) {
      return (valid: false, details: 'Deck cannot have more than 100 cards');
    }

    // Verifica limite de 4 cópias (exceto terrenos básicos)
    for (final deckCard in cards) {
      final isBasicLand = deckCard.card.typeLine.toLowerCase().contains(
        'basic land',
      );
      if (!isBasicLand && deckCard.quantity > 4) {
        return (
          valid: false,
          details: 'Cannot have more than 4 copies of ${deckCard.card.name}',
        );
      }
    }

    return (valid: true, details: null);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'cards': cards.map((c) => c.toJson()).toList(),
    };
  }

  factory Deck.fromJson(Map<String, dynamic> json) {
    return Deck(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      cards: (json['cards'] as List)
          .map((c) => DeckCard.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}
