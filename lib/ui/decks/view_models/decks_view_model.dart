import 'dart:async';
import 'package:flutter/material.dart';
import 'package:magic/data/repositories/deck/deck_repository.dart';
import 'package:magic/domain/models/deck.dart';
import 'package:magic/utils/result.dart';

class DecksViewModel extends ChangeNotifier {
  final DeckRepository _deckRepository;
  StreamSubscription<List<Deck>>? decksSubscription;

  DecksViewModel(this._deckRepository) {
    _listenToDecks();
  }

  List<Deck> _decks = [];
  List<Deck> get decks => _decks;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void _listenToDecks() {
    _isLoading = true;
    notifyListeners();

    decksSubscription = _deckRepository.getUserDecksStream().listen(
      (decksList) {
        _decks = decksList;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<void> refresh() async {
    await decksSubscription?.cancel();
    _listenToDecks();
  }

  Future<bool> deleteDeck(String deckId) async {
    final result = await _deckRepository.deleteDeck(deckId);

    switch (result) {
      case Ok():
        return true;
      case Error error:
        _errorMessage = error.error.toString();
        notifyListeners();
        return false;
    }
  }

  @override
  void dispose() {
    decksSubscription?.cancel();
    super.dispose();
  }
}
