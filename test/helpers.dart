import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/repositories/deck/deck_repository.dart';
import 'package:magic/domain/model/card.dart' as magic;
import 'package:magic/domain/model/deck.dart';
import 'package:magic/domain/model/deck_card.dart';
import 'package:magic/utils/result.dart';

// ---------------------------------------------------------------------------
// Model factories
// ---------------------------------------------------------------------------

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

// ---------------------------------------------------------------------------
// Fake repositories
// ---------------------------------------------------------------------------

/// Auth repository whose async methods never complete (useful for loading
/// state tests where form validation is not the focus).
class FakeAuthRepository implements AuthRepository {
  @override
  Stream<User?> authStateChanges() => const Stream.empty();

  @override
  Future<Result<UserCredential>> signInWithEmailAndPassword(
    String email,
    String password,
  ) => Completer<Result<UserCredential>>().future;

  @override
  Future<Result<void>> signUpUser(
    String userName,
    String email,
    String password,
  ) => Completer<Result<void>>().future;

  @override
  Future<Result<void>> signOut() async => Result.ok(null);
}

/// Card repository that returns immediately with provided cards or error.
class FakeCardRepository implements CardRepository {
  final List<magic.Card> cards;
  final Exception? error;

  FakeCardRepository({this.cards = const [], this.error});

  @override
  Future<Result<List<magic.Card>>> getNRandomCards(int n) async {
    if (error != null) return Result.error(error!);
    return Result.ok(cards);
  }

  @override
  Future<Result<List<magic.Card>>> searchCards(String query) async {
    if (error != null) return Result.error(error!);
    return Result.ok(
      cards
          .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
          .toList(),
    );
  }

  @override
  Future<Result<magic.Card>> getCardByName(String cardName) async =>
      Result.error(Exception('not implemented'));

  @override
  Future<Result<magic.Card>> getCardById(String cardId) async =>
      Result.error(Exception('not implemented'));
}

/// Card repository whose futures never complete — keeps the ViewModel in the
/// loading state indefinitely.
class SlowFakeCardRepository implements CardRepository {
  @override
  Future<Result<List<magic.Card>>> getNRandomCards(int n) =>
      Completer<Result<List<magic.Card>>>().future;

  @override
  Future<Result<List<magic.Card>>> searchCards(String query) =>
      Completer<Result<List<magic.Card>>>().future;

  @override
  Future<Result<magic.Card>> getCardByName(String cardName) =>
      Completer<Result<magic.Card>>().future;

  @override
  Future<Result<magic.Card>> getCardById(String cardId) =>
      Completer<Result<magic.Card>>().future;
}

/// Deck repository that emits [initialDecks] (or an [error]) once via a stream.
class FakeDeckRepository implements DeckRepository {
  final StreamController<List<Deck>> _controller =
      StreamController<List<Deck>>();

  FakeDeckRepository({List<Deck>? initialDecks, Exception? error}) {
    if (error != null) {
      _controller.addError(error);
    } else {
      _controller.add(initialDecks ?? []);
    }
  }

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
  Future<Result<void>> deleteDeck(String deckId) async => Result.ok(null);

  void dispose() => _controller.close();
}

/// Deck repository whose stream never emits — keeps the ViewModel in the
/// loading state indefinitely.
class NeverEmitDeckRepository implements DeckRepository {
  final _controller = StreamController<List<Deck>>();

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
  Future<Result<void>> deleteDeck(String deckId) async => Result.ok(null);

  void dispose() => _controller.close();
}
