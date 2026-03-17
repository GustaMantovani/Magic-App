import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/cards/view_models/cards_view_model.dart';

import '../../../testing/fakes/repositories.dart';
import '../../../testing/models/factories.dart';

void main() {
  group('CardsViewModel', () {
    Future<void> settle() => Future.delayed(Duration.zero);

    group('initial state', () {
      test('isLoading is true before load completes', () {
        final vm = CardsViewModel(SlowFakeCardRepository());
        expect(vm.isLoading, isTrue);
      });

      test('isLoading becomes false after load', () async {
        final vm = CardsViewModel(FakeCardRepository());
        await settle();
        expect(vm.isLoading, isFalse);
      });

      test('cards returns empty list before any data', () {
        final vm = CardsViewModel(SlowFakeCardRepository());
        expect(vm.cards, isEmpty);
      });

      test('cards is populated after load', () async {
        final cards = [makeCard(id: 'c1'), makeCard(id: 'c2', name: 'Bolt')];
        final vm = CardsViewModel(FakeCardRepository(cards: cards));
        await settle();
        expect(vm.cards.length, 2);
      });

      test('errorMessage is set on repository error', () async {
        final vm = CardsViewModel(
          FakeCardRepository(error: Exception('Network error')),
        );
        await settle();
        expect(vm.errorMessage, isNotNull);
        expect(vm.errorMessage, contains('Network error'));
      });
    });

    group('searchCards', () {
      test('empty query reloads all cards', () async {
        final cards = [makeCard(id: 'c1'), makeCard(id: 'c2', name: 'Bolt')];
        final vm = CardsViewModel(FakeCardRepository(cards: cards));
        await settle();

        // Search then clear — should reload all cards
        await vm.searchCards('Bolt');
        await vm.searchCards('');
        expect(vm.cards.length, 2);
      });

      test('non-empty query filters results', () async {
        final cards = [
          makeCard(id: 'c1', name: 'Lightning Bolt'),
          makeCard(id: 'c2', name: 'Counterspell'),
        ];
        final vm = CardsViewModel(FakeCardRepository(cards: cards));
        await settle();

        await vm.searchCards('Bolt');
        expect(vm.cards.length, 1);
        expect(vm.cards.first.name, 'Lightning Bolt');
      });

      test('sets errorMessage when search fails', () async {
        final vm = CardsViewModel(
          FakeCardRepository(error: Exception('Scryfall down')),
        );
        await settle();

        await vm.searchCards('anything');
        expect(vm.errorMessage, isNotNull);
        expect(vm.errorMessage, contains('Scryfall down'));
      });

      test('searchQuery is updated', () async {
        final vm = CardsViewModel(FakeCardRepository());
        await settle();
        await vm.searchCards('Island');
        expect(vm.searchQuery, 'Island');
      });
    });
  });
}
