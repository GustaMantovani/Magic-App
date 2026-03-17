import 'package:magic/utils/result.dart';
import 'package:magic/domain/models/card.dart';

abstract class CardRepository {
  Future<Result<List<Card>>> getNRandomCards(int n);
  Future<Result<Card>> getCardByName(String cardName);
  Future<Result<Card>> getCardById(String cardId);
  Future<Result<List<Card>>> searchCards(String query);
}
