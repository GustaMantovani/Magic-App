// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Card _$CardFromJson(Map<String, dynamic> json) => _Card(
  id: json['id'] as String,
  name: json['name'] as String,
  manaCost: json['manaCost'] as String?,
  typeLine: json['typeLine'] as String,
  oracleText: json['oracleText'] as String?,
  types: (json['types'] as List<dynamic>).map((e) => e as String).toList(),
  colors: (json['colors'] as List<dynamic>).map((e) => e as String).toList(),
  setCode: json['setCode'] as String?,
  rarity: json['rarity'] as String?,
  imageUrl: json['imageUrl'] as String?,
);

Map<String, dynamic> _$CardToJson(_Card instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'manaCost': instance.manaCost,
  'typeLine': instance.typeLine,
  'oracleText': instance.oracleText,
  'types': instance.types,
  'colors': instance.colors,
  'setCode': instance.setCode,
  'rarity': instance.rarity,
  'imageUrl': instance.imageUrl,
};
