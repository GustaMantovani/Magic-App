import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scryfall_api/scryfall_api.dart';

part 'card.freezed.dart';
part 'card.g.dart';

@freezed
sealed class Card with _$Card {
  const factory Card({
    required String id,
    required String name,
    String? manaCost,
    required String typeLine,
    String? oracleText,
    required List<String> types,
    required List<String> colors,
    String? setCode,
    String? rarity,
    String? imageUrl,
  }) = _Card;

  factory Card.fromJson(Map<String, dynamic> json) => _$CardFromJson(json);

  factory Card.fromMtg(MtgCard mtg) {
    return Card(
      id: mtg.id,
      name: mtg.name,
      typeLine: mtg.typeLine,
      types: mtg.typeLine.split(' '), // simplification
      colors:
          mtg.colors?.map((c) => c.toString().split('.').last).toList() ?? [],
      manaCost: mtg.manaCost,
      oracleText: mtg.oracleText,
      imageUrl: mtg.imageUris?.normal.toString(),
      setCode: mtg.set,
      rarity: mtg.rarity.toString().split('.').last,
    );
  }
}
