import 'package:magic/utils/result.dart';
import 'package:scryfall_api/scryfall_api.dart';

class ScryfallApiService {
  final ScryfallApiClient _apiService;

  ScryfallApiService(this._apiService);

  Future<Result<MtgCard>> getRandomCard() async {
    try {
      final response = await _apiService.getRandomCard();
      print(response.name);
      return Result.ok(response);
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }
}
