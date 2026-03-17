import 'package:magic/data/repositories/deck/deck_repository.dart';
import 'package:magic/data/services/firestores_storage_service.dart';
import 'package:magic/domain/models/deck.dart';
import 'package:magic/utils/result.dart';

class DeckRemoteRepository implements DeckRepository {
  final FirestoresStorageService _storageService;

  DeckRemoteRepository(this._storageService);

  @override
  Future<Result<void>> saveDeck(Deck deck) async {
    return await _storageService.saveDeck(deck);
  }

  @override
  Future<Result<List<Deck>>> getUserDecks() async {
    return await _storageService.getUserDecks();
  }

  @override
  Stream<List<Deck>> getUserDecksStream() {
    return _storageService.getUserDecksStream();
  }

  @override
  Future<Result<Deck>> getDeckById(String deckId) async {
    return await _storageService.getDeckById(deckId);
  }

  @override
  Future<Result<void>> deleteDeck(String deckId) async {
    return await _storageService.deleteDeck(deckId);
  }
}
