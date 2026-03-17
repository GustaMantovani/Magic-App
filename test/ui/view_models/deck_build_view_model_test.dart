import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/deck_build/view_models/deck_build_view_model.dart';

import '../../../testing/fakes/repositories.dart';
import '../../../testing/models/factories.dart';

void main() {
  group('DeckBuildViewModel', () {
    late DeckBuildViewModel vm;

    setUp(() {
      vm = DeckBuildViewModel(FakeDeckRepository(), FakeCardRepository());
    });

    // Wait for the async _loadCards() triggered by the constructor to finish.
    Future<void> settle() => Future.delayed(Duration.zero);

    // -------------------------------------------------------------------------
    // Initial state
    // -------------------------------------------------------------------------

    group('initial state', () {
      test('isLoading is true before cards load', () async {
        // Use a slow repository so the load never completes
        final slowVm = DeckBuildViewModel(
          FakeDeckRepository(),
          SlowFakeCardRepository(),
        );
        expect(slowVm.isLoading, isTrue);
      });

      test('isLoading becomes false after cards load', () async {
        await settle();
        expect(vm.isLoading, isFalse);
      });

      test('deckName is empty', () {
        expect(vm.deckName, isEmpty);
      });

      test('deckCards is empty', () {
        expect(vm.deckCards, isEmpty);
      });

      test('canSave is false when name is empty', () {
        expect(vm.canSave, isFalse);
      });

      test('isEditing returns false', () {
        expect(vm.isEditing(), isFalse);
      });
    });

    // -------------------------------------------------------------------------
    // setDeckName / canSave
    // -------------------------------------------------------------------------

    group('setDeckName', () {
      test('updates deckName', () {
        vm.setDeckName('Blue Control');
        expect(vm.deckName, 'Blue Control');
      });

      test('canSave is true when name is non-empty', () {
        vm.setDeckName('My Deck');
        expect(vm.canSave, isTrue);
      });

      test('canSave is false when name is only whitespace', () {
        vm.setDeckName('   ');
        expect(vm.canSave, isFalse);
      });
    });

    // -------------------------------------------------------------------------
    // addCard
    // -------------------------------------------------------------------------

    group('addCard', () {
      test('adds a new card with quantity 1', () {
        final card = makeCard();
        vm.addCard(card);
        expect(vm.getCardQuantity(card), 1);
      });

      test('increments quantity when card already exists', () {
        final card = makeCard();
        vm.addCard(card);
        vm.addCard(card);
        expect(vm.getCardQuantity(card), 2);
      });

      test('does not exceed 4 copies for non-basic-land', () {
        final card = makeCard(typeLine: 'Instant');
        for (var i = 0; i < 6; i++) {
          vm.addCard(card);
        }
        expect(vm.getCardQuantity(card), 4);
      });

      test('allows more than 4 copies of a basic land', () {
        final land = makeCard(
          id: 'island',
          name: 'Island',
          typeLine: 'Basic Land — Island',
        );
        for (var i = 0; i < 20; i++) {
          vm.addCard(land);
        }
        expect(vm.getCardQuantity(land), 20);
      });

      test('updates totalCards', () {
        vm.addCard(makeCard(id: 'c1'));
        vm.addCard(makeCard(id: 'c1'));
        vm.addCard(makeCard(id: 'c2', name: 'Counterspell'));
        expect(vm.totalCards, 3);
      });

      test('updates uniqueCards', () {
        vm.addCard(makeCard(id: 'c1'));
        vm.addCard(makeCard(id: 'c1'));
        vm.addCard(makeCard(id: 'c2', name: 'Counterspell'));
        expect(vm.uniqueCards, 2);
      });
    });

    // -------------------------------------------------------------------------
    // removeCard
    // -------------------------------------------------------------------------

    group('removeCard', () {
      test('decrements quantity when > 1', () {
        final card = makeCard();
        vm.addCard(card);
        vm.addCard(card);
        vm.removeCard(card);
        expect(vm.getCardQuantity(card), 1);
      });

      test('removes card entirely when quantity reaches 0', () {
        final card = makeCard();
        vm.addCard(card);
        vm.removeCard(card);
        expect(vm.getCardQuantity(card), 0);
        expect(vm.deckCards, isEmpty);
      });

      test('does nothing when card is not in deck', () {
        final card = makeCard();
        vm.removeCard(card); // should not throw
        expect(vm.deckCards, isEmpty);
      });
    });

    // -------------------------------------------------------------------------
    // removeAllCopies
    // -------------------------------------------------------------------------

    group('removeAllCopies', () {
      test('removes card regardless of quantity', () {
        final card = makeCard();
        vm.addCard(card);
        vm.addCard(card);
        vm.addCard(card);
        vm.removeAllCopies(card);
        expect(vm.getCardQuantity(card), 0);
        expect(vm.deckCards, isEmpty);
      });
    });

    // -------------------------------------------------------------------------
    // getCardQuantity
    // -------------------------------------------------------------------------

    group('getCardQuantity', () {
      test('returns 0 for a card not in the deck', () {
        expect(vm.getCardQuantity(makeCard()), 0);
      });

      test('returns the current quantity for a card in the deck', () {
        final card = makeCard();
        vm.addCard(card);
        vm.addCard(card);
        expect(vm.getCardQuantity(card), 2);
      });
    });

    // -------------------------------------------------------------------------
    // enterEditMode
    // -------------------------------------------------------------------------

    group('enterEditMode', () {
      test('sets deckName from deck', () {
        vm.enterEditMode(makeDeck(name: 'Red Aggro'));
        expect(vm.deckName, 'Red Aggro');
      });

      test('populates deckCards from deck', () {
        final deck = makeDeck(
          cards: [
            makeDeckCard(quantity: 3),
            makeDeckCard(
              card: makeCard(id: 'c2', name: 'Bolt'),
              quantity: 2,
            ),
          ],
        );
        vm.enterEditMode(deck);
        expect(vm.deckCards.length, 2);
      });

      test('isEditing returns true after enterEditMode', () {
        vm.enterEditMode(makeDeck());
        expect(vm.isEditing(), isTrue);
      });
    });

    // -------------------------------------------------------------------------
    // clear
    // -------------------------------------------------------------------------

    group('clear', () {
      test('resets all state to defaults', () {
        vm.setDeckName('Test');
        vm.addCard(makeCard());
        vm.clear();
        expect(vm.deckName, isEmpty);
        expect(vm.deckCards, isEmpty);
        expect(vm.isEditing(), isFalse);
        expect(vm.errorMessage, isNull);
      });
    });

    // -------------------------------------------------------------------------
    // searchCards
    // -------------------------------------------------------------------------

    group('searchCards', () {
      test('sets searchQuery', () async {
        await vm.searchCards('Bolt');
        expect(vm.searchQuery, 'Bolt');
      });

      test('empty query triggers getNRandomCards (reload)', () async {
        final cards = [makeCard(id: 'c1'), makeCard(id: 'c2', name: 'Island')];
        final vmWithCards = DeckBuildViewModel(
          FakeDeckRepository(),
          FakeCardRepository(cards: cards),
        );
        await vmWithCards.searchCards('');
        expect(vmWithCards.availableCards.length, 2);
      });

      test('non-empty query filters available cards', () async {
        final cards = [
          makeCard(id: 'c1'),
          makeCard(id: 'c2', name: 'Counterspell'),
        ];
        final vmWithCards = DeckBuildViewModel(
          FakeDeckRepository(),
          FakeCardRepository(cards: cards),
        );
        await vmWithCards.searchCards('Counterspell');
        expect(vmWithCards.availableCards.length, 1);
        expect(vmWithCards.availableCards.first.name, 'Counterspell');
      });

      test('sets errorMessage on repository error', () async {
        final vmWithError = DeckBuildViewModel(
          FakeDeckRepository(),
          FakeCardRepository(error: Exception('API down')),
        );
        await vmWithError.searchCards('Bolt');
        expect(vmWithError.errorMessage, isNotNull);
        expect(vmWithError.errorMessage, contains('API down'));
      });
    });
  });
}
