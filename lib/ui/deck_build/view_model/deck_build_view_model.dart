import 'package:flutter/material.dart' hide Card;
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/repositories/deck/deck_repository.dart';
import 'package:magic/domain/model/card.dart';
import 'package:magic/domain/model/deck.dart';
import 'package:magic/domain/model/deck_card.dart';
import 'package:magic/utils/result.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DeckBuildViewModel extends ChangeNotifier {
  final DeckRepository _deckRepository;
  final CardRepository _cardRepository;

  DeckBuildViewModel(this._deckRepository, this._cardRepository) {
    _loadCards();
  }

  // Available cards to add
  List<Card> _availableCards = [];
  List<Card> get availableCards => _availableCards;

  // Deck being built
  final Map<String, DeckCard> _deckCards = {};
  List<DeckCard> get deckCards => _deckCards.values.toList();

  String _deckName = '';
  String get deckName => _deckName;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // Computed properties
  int get totalCards =>
      _deckCards.values.fold(0, (sum, dc) => sum + dc.quantity);
  int get uniqueCards => _deckCards.length;

  Deck get currentDeck => Deck(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    userId: '',
    name: _deckName,
    cards: deckCards,
  );

  bool get canSave => _deckName.trim().isNotEmpty;

  void setDeckName(String name) {
    _deckName = name;
    notifyListeners();
  }

  Future<void> _loadCards() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _cardRepository.getNRandomCards(0);

    switch (result) {
      case Ok<List<Card>> success:
        _availableCards = success.value;
      case Error<List<Card>> error:
        _errorMessage = error.error.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchCards(String query) async {
    _searchQuery = query;

    if (query.isEmpty) {
      await _loadCards();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _cardRepository.searchCards(query);

    switch (result) {
      case Ok<List<Card>> success:
        _availableCards = success.value;
      case Error<List<Card>> error:
        _errorMessage = error.error.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void addCard(Card card) {
    if (_deckCards.containsKey(card.id)) {
      final currentQuantity = _deckCards[card.id]!.quantity;
      final isBasicLand = card.typeLine.toLowerCase().contains('basic land');

      if (!isBasicLand && currentQuantity >= 4) {
        return; // Already at max
      }

      _deckCards[card.id] = DeckCard(card: card, quantity: currentQuantity + 1);
    } else {
      _deckCards[card.id] = DeckCard(card: card, quantity: 1);
    }
    notifyListeners();
  }

  void removeCard(Card card) {
    if (_deckCards.containsKey(card.id)) {
      final currentQuantity = _deckCards[card.id]!.quantity;

      if (currentQuantity > 1) {
        _deckCards[card.id] = DeckCard(
          card: card,
          quantity: currentQuantity - 1,
        );
      } else {
        _deckCards.remove(card.id);
      }
      notifyListeners();
    }
  }

  void removeAllCopies(Card card) {
    _deckCards.remove(card.id);
    notifyListeners();
  }

  int getCardQuantity(Card card) {
    return _deckCards[card.id]?.quantity ?? 0;
  }

  Future<bool> saveDeck() async {
    if (!canSave) return false;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _errorMessage = 'No user logged in';
      notifyListeners();
      return false;
    }

    final deck = Deck(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: user.uid,
      name: _deckName,
      cards: deckCards,
    );

    final result = await _deckRepository.saveDeck(deck);

    switch (result) {
      case Ok():
        _deckName = '';
        return true;
      case Error error:
        _errorMessage = error.error.toString();
        notifyListeners();
        return false;
    }
  }
}
