import 'package:magic/data/repositories/cards/card_repository.dart';
import 'package:magic/domain/models/card.dart';
import 'package:magic/ui/core/view_models/abstract_view_model.dart';

class CardsViewModel extends ViewModel<List<Card>> {
  final CardRepository _cardRepository;
  String _searchQuery = '';

  CardsViewModel(this._cardRepository) {
    load();
  }

  List<Card> get cards => modelEntity ?? [];
  String get searchQuery => _searchQuery;

  Future<void> load({bool forcedUpdate = false}) async {
    await repositoryLoad(
      forcedUpdate: forcedUpdate,
      repositoryCall: () => _cardRepository.getNRandomCards(20),
    );
  }

  Future<void> searchCards(String query) async {
    _searchQuery = query;

    if (query.isEmpty) {
      await load(forcedUpdate: true);
      return;
    }

    await repositoryLoad(
      forcedUpdate: true,
      repositoryCall: () => _cardRepository.searchCards(query),
    );
  }
}
