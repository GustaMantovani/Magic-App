import 'package:magic/utils/result.dart';
import 'package:scryfall_api/scryfall_api.dart';

class ScryfallApiService {
  final ScryfallApiClient _apiService;

  ScryfallApiService(this._apiService);

  Future<Result<MtgCard>> getRandomCard() async {
    try {
      final response = await _apiService.getRandomCard();
      return Result.ok(response);
    } on ScryfallException catch (e) {
      return Result.error(Exception('Scryfall API error: ${e.details}'));
    } catch (e) {
      return Result.error(Exception('Unexpected error: ${e.toString()}'));
    }
  }

  Future<Result<MtgCard>> getCardByName(String cardName) async {
    try {
      final response = await _apiService.getCardByName(cardName);
      return Result.ok(response);
    } on ScryfallException catch (e) {
      return Result.error(Exception('Scryfall API error: ${e.details}'));
    } catch (e) {
      return Result.error(Exception('Unexpected error: ${e.toString()}'));
    }
  }

  Future<Result<MtgCard>> getCardById(String cardId) async {
    try {
      final response = await _apiService.getCardById(cardId);
      return Result.ok(response);
    } on ScryfallException catch (e) {
      return Result.error(Exception('Scryfall API error: ${e.details}'));
    } catch (e) {
      return Result.error(Exception('Unexpected error: ${e.toString()}'));
    }
  }

  Future<Result<PaginableList<MtgCard>>> searchCards(String query) async {
    try {
      final response = await _apiService.searchCards(query);
      return Result.ok(response);
    } on ScryfallException catch (e) {
      if (e.status == 404) {
        return Result.ok(
          PaginableList(data: [], hasMore: false, totalCards: 0),
        );
      }
      return Result.error(Exception('Scryfall API error: ${e.details}'));
    } catch (e) {
      return Result.error(Exception('Unexpected error: ${e.toString()}'));
    }
  }
}
