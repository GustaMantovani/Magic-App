import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/deck_view/view_models/deck_view_view_model.dart';

import '../../../testing/models/factories.dart';

void main() {
  group('DeckViewViewModel', () {
    group('deckName', () {
      test('returns the deck name', () {
        final vm = DeckViewViewModel(makeDeck(name: 'Blue Control'));
        expect(vm.deckName, 'Blue Control');
      });
    });

    group('totalCards', () {
      test('returns 0 for an empty deck', () {
        final vm = DeckViewViewModel(makeDeck());
        expect(vm.totalCards, 0);
      });

      test('sums quantities across all deck cards', () {
        final deck = makeDeck(
          cards: [
            makeDeckCard(quantity: 4),
            makeDeckCard(
              card: makeCard(id: 'c2', name: 'Island'),
              quantity: 20,
            ),
          ],
        );
        expect(DeckViewViewModel(deck).totalCards, 24);
      });

      test('counts a single card with quantity 1', () {
        final deck = makeDeck(cards: [makeDeckCard(quantity: 1)]);
        expect(DeckViewViewModel(deck).totalCards, 1);
      });
    });

    group('uniqueCards', () {
      test('returns 0 for an empty deck', () {
        expect(DeckViewViewModel(makeDeck()).uniqueCards, 0);
      });

      test('returns the number of distinct cards regardless of quantity', () {
        final deck = makeDeck(
          cards: [
            makeDeckCard(quantity: 4),
            makeDeckCard(
              card: makeCard(id: 'c2', name: 'Bolt'),
              quantity: 4,
            ),
            makeDeckCard(
              card: makeCard(id: 'c3', name: 'Island'),
              quantity: 20,
            ),
          ],
        );
        expect(DeckViewViewModel(deck).uniqueCards, 3);
      });
    });

    group('cardsByType', () {
      test('returns empty map for an empty deck', () {
        expect(DeckViewViewModel(makeDeck()).cardsByType, isEmpty);
      });

      test('groups cards by the part before "—" in typeLine', () {
        final deck = makeDeck(
          cards: [
            makeDeckCard(
              card: makeCard(
                id: 'c1',
                name: 'Bolt',
                typeLine: 'Instant — Spell',
              ),
              quantity: 4,
            ),
            makeDeckCard(
              card: makeCard(
                id: 'c2',
                name: 'Goblin',
                typeLine: 'Creature — Goblin',
              ),
              quantity: 4,
            ),
          ],
        );
        final grouped = DeckViewViewModel(deck).cardsByType;
        expect(grouped.keys, containsAll(['Instant', 'Creature']));
        expect(grouped['Instant']!.length, 1);
        expect(grouped['Creature']!.length, 1);
      });

      test('groups multiple cards under the same type', () {
        final deck = makeDeck(
          cards: [
            makeDeckCard(
              card: makeCard(
                id: 'c1',
                name: 'Bolt',
                typeLine: 'Instant — Spell',
              ),
            ),
            makeDeckCard(
              card: makeCard(
                id: 'c2',
                name: 'Counterspell',
                typeLine: 'Instant',
              ),
            ),
          ],
        );
        final grouped = DeckViewViewModel(deck).cardsByType;
        expect(grouped['Instant']!.length, 2);
      });

      test('uses full typeLine as key when there is no "—"', () {
        final deck = makeDeck(
          cards: [
            makeDeckCard(
              card: makeCard(id: 'c1', name: 'Bolt', typeLine: 'Instant'),
            ),
          ],
        );
        final grouped = DeckViewViewModel(deck).cardsByType;
        expect(grouped.containsKey('Instant'), isTrue);
      });

      test('returns keys sorted alphabetically', () {
        final deck = makeDeck(
          cards: [
            makeDeckCard(
              card: makeCard(id: 'c1', name: 'Bolt', typeLine: 'Sorcery'),
            ),
            makeDeckCard(
              card: makeCard(
                id: 'c2',
                name: 'Goblin',
                typeLine: 'Creature — Goblin',
              ),
            ),
            makeDeckCard(
              card: makeCard(
                id: 'c3',
                name: 'Counterspell',
                typeLine: 'Instant',
              ),
            ),
          ],
        );
        final keys = DeckViewViewModel(deck).cardsByType.keys.toList();
        expect(keys, ['Creature', 'Instant', 'Sorcery']);
      });
    });
  });
}
