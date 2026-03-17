import 'package:magic/utils/result.dart';
import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/data/services/scryfall_api_service.dart';
import 'package:magic/domain/models/card.dart';
import 'package:magic/utils/card.dart';
import 'package:scryfall_api/scryfall_api.dart';

class CardRemoteRepository implements CardRepository {
  final ScryfallApiService _scryfallApiService;

  CardRemoteRepository(this._scryfallApiService);

  @override
  Future<Result<List<Card>>> getNRandomCards(int n) async {
    final List<Card> cards = List.of([]);

    for (int count = 0; count < n; count++) {
      final response = await _scryfallApiService.getRandomCard();

      if (response is Error<MtgCard>) {
        return Result.error(response.error);
      }

      final apiCard = (response as Ok<MtgCard>).value;

      cards.add(fromMtgToCard(apiCard));
    }

    return Result.ok(cards);
  }

  @override
  Future<Result<Card>> getCardByName(String cardName) async {
    final response = await _scryfallApiService.getCardByName(cardName);

    if (response is Error<MtgCard>) {
      return Result.error(response.error);
    }

    final apiCard = (response as Ok<MtgCard>).value;
    return Result.ok(fromMtgToCard(apiCard));
  }

  @override
  Future<Result<Card>> getCardById(String cardId) async {
    final response = await _scryfallApiService.getCardById(cardId);

    if (response is Error<MtgCard>) {
      return Result.error(response.error);
    }

    final apiCard = (response as Ok<MtgCard>).value;
    return Result.ok(fromMtgToCard(apiCard));
  }

  @override
  Future<Result<List<Card>>> searchCards(String query) async {
    final response = await _scryfallApiService.searchCards(query);

    if (response is Error<PaginableList<MtgCard>>) {
      return Result.error(response.error);
    }

    final paginableList = (response as Ok<PaginableList<MtgCard>>).value;
    final cards = paginableList.data
        .map((apiCard) => fromMtgToCard(apiCard))
        .toList();
    return Result.ok(cards);
  }
}
