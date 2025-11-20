import 'package:magic/domain/model/card.dart';
import 'package:scryfall_api/scryfall_api.dart';

List<String> _extractTypes(String typeLine) {
  if (typeLine.isEmpty) return [];

  final parts = typeLine.split('—').first.trim();

  return parts.split(' ').map((e) => e.trim()).toList();
}

List<String> _extractColors(List<Color>? colors) {
  if (colors == null) return [];

  return colors.map((c) => c.name.toUpperCase()).toList();
}

Card fromMtgToCard(MtgCard mtgCard) {
  return Card(
    id: mtgCard.id,
    name: mtgCard.name,
    manaCost: mtgCard.manaCost,
    typeLine: mtgCard.typeLine,
    oracleText: mtgCard.oracleText,
    types: _extractTypes(mtgCard.typeLine),
    colors: _extractColors(mtgCard.colors),
    setCode: mtgCard.set,
    rarity: mtgCard.rarity.name,
    imageUrl: mtgCard.imageUris?.normal.toString(),
  );
}
