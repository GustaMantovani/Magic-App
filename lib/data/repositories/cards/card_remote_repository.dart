import 'package:magic/core/result.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/services/scryfall_api_service.dart';
import 'package:magic/domain/model/card.dart';
import 'package:magic/utils/card_converter.dart';
import 'package:scryfall_api/scryfall_api.dart';

class CardRemoteRepository implements CardRepository {
  final ScryfallApiService _scryfall_api_service;

  CardRemoteRepository(this._scryfall_api_service);

  @override
  Future<Result<List<Card>>> getNRandomCards(int n) async {
    final List<Card> cards = List.of([]);

    for (int count = 0; count < n; count++) {
      final response = await _scryfall_api_service.getRandomCard();

      if (response is Error<MtgCard>) {
        return Result.error(response.error);
      }

      final apiCard = (response as Ok<MtgCard>).value;

      cards.add(fromMtgToCard(apiCard));
    }

    return Result.ok(cards);
  }
}
