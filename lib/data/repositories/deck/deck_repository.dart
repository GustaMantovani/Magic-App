import 'package:magic/domain/models/deck.dart';
import 'package:magic/utils/result.dart';

abstract class DeckRepository {
  Future<Result<void>> saveDeck(Deck deck);
  Future<Result<List<Deck>>> getUserDecks();
  Stream<List<Deck>> getUserDecksStream();
  Future<Result<Deck>> getDeckById(String deckId);
  Future<Result<void>> deleteDeck(String deckId);
}
