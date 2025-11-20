// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeckCard _$DeckCardFromJson(Map<String, dynamic> json) => _DeckCard(
  card: Card.fromJson(json['card'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$DeckCardToJson(_DeckCard instance) => <String, dynamic>{
  'card': instance.card,
  'quantity': instance.quantity,
};
