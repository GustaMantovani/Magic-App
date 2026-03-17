import 'package:magic/domain/models/card.dart' as magic;
import 'package:magic/domain/models/deck.dart';
import 'package:magic/domain/models/deck_card.dart';

magic.Card makeCard({
  String id = 'card-1',
  String name = 'Lightning Bolt',
  String? manaCost = '{R}',
  String typeLine = 'Instant',
  String? rarity = 'common',
  List<String> colors = const ['R'],
  String? imageUrl,
}) => magic.Card(
  id: id,
  name: name,
  manaCost: manaCost,
  typeLine: typeLine,
  types: const [],
  colors: colors,
  rarity: rarity,
  imageUrl: imageUrl,
);

DeckCard makeDeckCard({magic.Card? card, int quantity = 1}) =>
    DeckCard(card: card ?? makeCard(), quantity: quantity);

Deck makeDeck({
  String id = 'deck-1',
  String userId = 'user-1',
  String name = 'My Deck',
  List<DeckCard> cards = const [],
}) => Deck(id: id, userId: userId, name: name, cards: cards);
