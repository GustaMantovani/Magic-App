// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Deck _$DeckFromJson(Map<String, dynamic> json) => _Deck(
  id: json['id'] as String,
  userId: json['userId'] as String,
  name: json['name'] as String,
  cards: (json['cards'] as List<dynamic>)
      .map((e) => DeckCard.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DeckToJson(_Deck instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'name': instance.name,
  'cards': instance.cards,
};
