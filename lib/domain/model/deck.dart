import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:magic/domain/model/deck_card.dart';

part 'deck.freezed.dart';
part 'deck.g.dart';

@freezed
sealed class Deck with _$Deck {
  const factory Deck({
    required String id,
    required String userId,
    required String name,
    required List<DeckCard> cards,
  }) = _Deck;

  factory Deck.fromJson(Map<String, dynamic> json) => _$DeckFromJson(json);
}
