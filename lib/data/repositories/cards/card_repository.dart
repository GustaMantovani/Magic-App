import 'package:magic/core/result.dart';
import 'package:magic/domain/model/card.dart';

abstract class CardRepository {
  Future<Result<List<Card>>> getNRandomCards(int n);
}
