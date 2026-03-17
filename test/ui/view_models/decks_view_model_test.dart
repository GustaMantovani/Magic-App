import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:magic/data/repositories/deck/deck_repository.dart';
import 'package:magic/domain/models/deck.dart';
import 'package:magic/ui/decks/view_models/decks_view_model.dart';
import 'package:magic/utils/result.dart';

import '../../../testing/fakes/repositories.dart';
import '../../../testing/models/factories.dart';

void main() {
  group('DecksViewModel', () {
    Future<void> settle() => Future.delayed(Duration.zero);

    group('loading state', () {
      test('isLoading is true before stream emits', () {
        final vm = DecksViewModel(NeverEmitDeckRepository());
        expect(vm.isLoading, isTrue);
      });

      test('isLoading becomes false after stream emits', () async {
        final vm = DecksViewModel(FakeDeckRepository());
        await settle();
        expect(vm.isLoading, isFalse);
      });
    });

    group('decks list', () {
      test('decks is empty before stream emits', () {
        final vm = DecksViewModel(NeverEmitDeckRepository());
        expect(vm.decks, isEmpty);
      });

      test('decks is populated when stream emits', () async {
        final decks = [
          makeDeck(id: 'd1', name: 'Red Aggro'),
          makeDeck(id: 'd2', name: 'Blue Control'),
        ];
        final vm = DecksViewModel(FakeDeckRepository(initialDecks: decks));
        await settle();
        expect(vm.decks.length, 2);
        expect(
          vm.decks.map((d) => d.name),
          containsAll(['Red Aggro', 'Blue Control']),
        );
      });
    });

    group('error state', () {
      test('errorMessage is set when stream emits an error', () async {
        final vm = DecksViewModel(
          FakeDeckRepository(error: Exception('Firestore unavailable')),
        );
        await settle();
        expect(vm.errorMessage, isNotNull);
        expect(vm.errorMessage, contains('Firestore unavailable'));
      });

      test('isLoading is false after stream error', () async {
        final vm = DecksViewModel(
          FakeDeckRepository(error: Exception('error')),
        );
        await settle();
        expect(vm.isLoading, isFalse);
      });
    });

    group('deleteDeck', () {
      test('returns true on success', () async {
        final vm = DecksViewModel(FakeDeckRepository());
        await settle();
        final result = await vm.deleteDeck('d1');
        expect(result, isTrue);
      });

      test('returns false and sets errorMessage on failure', () async {
        final vm = DecksViewModel(_ErrorDeckRepository());
        await settle();
        final result = await vm.deleteDeck('d1');
        expect(result, isFalse);
        expect(vm.errorMessage, isNotNull);
        expect(vm.errorMessage, contains('delete failed'));
      });
    });
  });
}

/// Deck repository whose [deleteDeck] always returns an error.
class _ErrorDeckRepository implements DeckRepository {
  final _controller = StreamController<List<Deck>>()..add([]);

  @override
  Stream<List<Deck>> getUserDecksStream() => _controller.stream;

  @override
  Future<Result<void>> saveDeck(Deck deck) async => Result.ok(null);

  @override
  Future<Result<List<Deck>>> getUserDecks() async => Result.ok([]);

  @override
  Future<Result<Deck>> getDeckById(String deckId) async =>
      Result.error(Exception('not implemented'));

  @override
  Future<Result<void>> deleteDeck(String deckId) async =>
      Result.error(Exception('delete failed'));
}
