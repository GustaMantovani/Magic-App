import 'card.dart';

class DeckCard {
  final Card card;
  final int quantity;

  const DeckCard({required this.card, required this.quantity});

  @override
  String toString() => 'DeckCard(card: ${card.name}, quantity: $quantity)';
}
