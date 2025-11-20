import 'package:freezed_annotation/freezed_annotation.dart';
import 'card.dart';

part 'deck_card.freezed.dart';
part 'deck_card.g.dart';

@freezed
sealed class DeckCard with _$DeckCard {
  const factory DeckCard({
    required Card card,
    required int quantity,
  }) = _DeckCard;

  factory DeckCard.fromJson(Map<String, dynamic> json) =>
      _$DeckCardFromJson(json);
}
