import 'package:scryfall_api/scryfall_api.dart';

class Card {
  final String id;
  final String name;
  final String? manaCost;
  final String typeLine;
  final String? oracleText;
  final List<String> types;
  final List<String> colors;
  final String? setCode;
  final String? rarity;
  final String? imageUrl;

  const Card({
    required this.id,
    required this.name,
    this.manaCost,
    required this.typeLine,
    this.oracleText,
    required this.types,
    required this.colors,
    this.setCode,
    this.rarity,
    this.imageUrl,
  });

  factory Card.fromMtg(MtgCard mtg) {
    return Card(
      id: mtg.id,
      name: mtg.name,
      typeLine: mtg.typeLine,
      types: mtg.typeLine.split(' '),
      colors:
          mtg.colors?.map((c) => c.toString().split('.').last).toList() ?? [],
      manaCost: mtg.manaCost,
      oracleText: mtg.oracleText,
      imageUrl: mtg.imageUris?.normal.toString(),
      setCode: mtg.set,
      rarity: mtg.rarity.toString().split('.').last,
    );
  }

  @override
  String toString() => 'Card(id: $id, name: $name)';
}
