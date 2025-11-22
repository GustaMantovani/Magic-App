import 'package:flutter/material.dart' hide Card;
import 'package:magic/utils/result.dart';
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
      case Ok<List<Card>> success:
        cards = success.value;
      case Error<List<Card>> error:
        errorMessage = error.error.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
