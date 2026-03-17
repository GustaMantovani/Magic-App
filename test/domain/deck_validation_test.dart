import 'package:flutter_test/flutter_test.dart';

import '../../testing/models/factories.dart';

void main() {
  group('Deck.validation', () {
    group('name', () {
      test('is invalid when name is empty', () {
        final deck = makeDeck(name: '');
        expect(deck.validation.valid, isFalse);
        expect(deck.validation.details, contains('name'));
      });

      test('is invalid when name is only whitespace', () {
        final deck = makeDeck(name: '   ');
        expect(deck.validation.valid, isFalse);
      });

      test('is valid when name has content', () {
        final deck = makeDeck(
          name: 'Red Aggro',
          cards: List.generate(
            60,
            (i) => makeDeckCard(
              card: makeCard(id: 'c$i', name: 'Card $i'),
            ),
          ),
        );
        expect(deck.validation.valid, isTrue);
      });
    });

    group('card count', () {
      test('is invalid when deck has no cards', () {
        final deck = makeDeck(name: 'Deck', cards: []);
        expect(deck.validation.valid, isFalse);
        expect(deck.validation.details, contains('one card'));
      });

      test('is invalid when total cards < 60', () {
        final deck = makeDeck(
          name: 'Deck',
          cards: List.generate(
            59,
            (i) => makeDeckCard(
              card: makeCard(id: 'c$i', name: 'Card $i'),
            ),
          ),
        );
        expect(deck.validation.valid, isFalse);
        expect(deck.validation.details, contains('60'));
      });

      test('is valid with exactly 60 cards', () {
        final deck = makeDeck(
          name: 'Deck',
          cards: List.generate(
            60,
            (i) => makeDeckCard(
              card: makeCard(id: 'c$i', name: 'Card $i'),
            ),
          ),
        );
        expect(deck.validation.valid, isTrue);
      });

      test('is valid with exactly 100 cards', () {
        final deck = makeDeck(
          name: 'Deck',
          cards: List.generate(
            100,
            (i) => makeDeckCard(
              card: makeCard(id: 'c$i', name: 'Card $i'),
            ),
          ),
        );
        expect(deck.validation.valid, isTrue);
      });

      test('is invalid when total cards > 100', () {
        final deck = makeDeck(
          name: 'Deck',
          cards: List.generate(
            101,
            (i) => makeDeckCard(
              card: makeCard(id: 'c$i', name: 'Card $i'),
            ),
          ),
        );
        expect(deck.validation.valid, isFalse);
        expect(deck.validation.details, contains('100'));
      });
    });

    group('copy limit', () {
      test('is invalid when a non-basic-land has more than 4 copies', () {
        final card = makeCard(
          id: 'c1',
          name: 'Lightning Bolt',
          typeLine: 'Instant',
        );
        final deck = makeDeck(
          name: 'Deck',
          cards: [
            makeDeckCard(card: card, quantity: 5),
            ...List.generate(
              55,
              (i) => makeDeckCard(
                card: makeCard(id: 'x$i', name: 'x$i'),
              ),
            ),
          ],
        );
        expect(deck.validation.valid, isFalse);
        expect(deck.validation.details, contains('Lightning Bolt'));
      });

      test('allows more than 4 copies of a basic land', () {
        final island = makeCard(
          id: 'island',
          name: 'Island',
          typeLine: 'Basic Land — Island',
        );
        final deck = makeDeck(
          name: 'Deck',
          cards: [
            makeDeckCard(card: island, quantity: 20),
            ...List.generate(
              40,
              (i) => makeDeckCard(
                card: makeCard(id: 'c$i', name: 'Card $i'),
              ),
            ),
          ],
        );
        expect(deck.validation.valid, isTrue);
      });

      test('allows exactly 4 copies of a non-basic-land', () {
        final bolt = makeCard(
          id: 'bolt',
          name: 'Lightning Bolt',
          typeLine: 'Instant',
        );
        final deck = makeDeck(
          name: 'Deck',
          cards: [
            makeDeckCard(card: bolt, quantity: 4),
            ...List.generate(
              56,
              (i) => makeDeckCard(
                card: makeCard(id: 'c$i', name: 'Card $i'),
              ),
            ),
          ],
        );
        expect(deck.validation.valid, isTrue);
      });
    });

    group('isValid', () {
      test('returns true when validation passes', () {
        final deck = makeDeck(
          name: 'Deck',
          cards: List.generate(
            60,
            (i) => makeDeckCard(
              card: makeCard(id: 'c$i', name: 'Card $i'),
            ),
          ),
        );
        expect(deck.isValid, isTrue);
      });

      test('returns false when validation fails', () {
        final deck = makeDeck(name: '', cards: []);
        expect(deck.isValid, isFalse);
      });
    });
  });
}
