import 'package:flutter/material.dart' hide Card;
import 'package:magic/core/result.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/domain/model/card.dart';

class CardsViewModel extends ChangeNotifier {
  final CardRepository _cardRepository;

  CardsViewModel(this._cardRepository);

  List<Card> cards = [];
  String? errorMessage;
  bool isLoading = false;

  Future<void> load() async {
    if (isLoading) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await _cardRepository.getNRandomCards(10);

    switch (result) {
      case Success<List<Card>> success:
        cards = success.data;
      case Failure<List<Card>> error:
        errorMessage = error.message;
    }

    isLoading = false;
    notifyListeners();
  }
}
