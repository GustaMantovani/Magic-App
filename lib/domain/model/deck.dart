import 'package:magic/domain/model/deck_card.dart';
import 'package:magic/domain/model/user.dart';

class Deck {
  final String id;
  final User user;
  final String name;
  final List<DeckCard> cards;

  const Deck({
    required this.id,
    required this.user,
    required this.name,
    required this.cards,
  });
}
