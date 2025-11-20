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

  @override
  String toString() => 'Deck(id: $id, name: $name, cards: ${cards.length})';
}
