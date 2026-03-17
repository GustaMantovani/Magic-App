import 'package:flutter/material.dart' as material;
import 'package:magic/domain/models/card.dart';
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

/// Utility functions for Magic card colors and rarities
class MagicCardUtils {
  static material.Color getColorForMana(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'white':
      case 'w':
        return material.Colors.white;
      case 'blue':
      case 'u':
        return material.Colors.blue;
      case 'black':
      case 'b':
        return material.Colors.black87;
      case 'red':
      case 'r':
        return material.Colors.red;
      case 'green':
      case 'g':
        return material.Colors.green;
      default:
        return material.Colors.grey;
    }
  }

  static material.Color getRarityColor(String rarity) {
    switch (rarity.toLowerCase()) {
      case 'common':
        return material.Colors.grey;
      case 'uncommon':
        return material.Colors.green;
      case 'rare':
        return material.Colors.amber;
      case 'mythic':
      case 'mythic_rare':
        return material.Colors.deepOrange;
      default:
        return material.Colors.grey;
    }
  }

  static String getRarityAbbreviation(String rarity) {
    switch (rarity.toLowerCase()) {
      case 'common':
        return 'C';
      case 'uncommon':
        return 'U';
      case 'rare':
        return 'R';
      case 'mythic':
      case 'mythic_rare':
        return 'M';
      default:
        return '?';
    }
  }

  static List<material.Color> getColorsFromCard(Card card) {
    return card.colors.map((color) => getColorForMana(color)).toList();
  }

  static material.Color getRarityColorFromCard(Card card) {
    return card.rarity != null
        ? getRarityColor(card.rarity!)
        : material.Colors.grey;
  }
}
