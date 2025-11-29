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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'manaCost': manaCost,
      'typeLine': typeLine,
      'oracleText': oracleText,
      'types': types,
      'colors': colors,
      'setCode': setCode,
      'rarity': rarity,
      'imageUrl': imageUrl,
    };
  }

  factory Card.fromJson(Map<String, dynamic> json) {
    return Card(
      id: json['id'] as String,
      name: json['name'] as String,
      manaCost: json['manaCost'] as String?,
      typeLine: json['typeLine'] as String,
      oracleText: json['oracleText'] as String?,
      types: (json['types'] as List?)?.cast<String>() ?? [],
      colors: (json['colors'] as List?)?.cast<String>() ?? [],
      setCode: json['setCode'] as String?,
      rarity: json['rarity'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }
}
