import 'card.dart';

class DeckCard {
  final Card card;
  final int quantity;

  const DeckCard({required this.card, required this.quantity});

  Map<String, dynamic> toJson() {
    return {'card': card.toJson(), 'quantity': quantity};
  }

  factory DeckCard.fromJson(Map<String, dynamic> json) {
    return DeckCard(
      card: Card.fromJson(json['card'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
    );
  }
}
