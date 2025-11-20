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

  @override
  String toString() => 'Card(id: $id, name: $name)';
}
