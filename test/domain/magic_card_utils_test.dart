import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/utils/card.dart';

import '../../testing/models/factories.dart';

void main() {
  group('MagicCardUtils.getColorForMana', () {
    test('returns blue for "U"', () {
      expect(MagicCardUtils.getColorForMana('U'), Colors.blue);
    });

    test('returns blue for "blue" (case-insensitive)', () {
      expect(MagicCardUtils.getColorForMana('blue'), Colors.blue);
    });

    test('returns red for "R"', () {
      expect(MagicCardUtils.getColorForMana('R'), Colors.red);
    });

    test('returns green for "G"', () {
      expect(MagicCardUtils.getColorForMana('G'), Colors.green);
    });

    test('returns black for "B"', () {
      expect(MagicCardUtils.getColorForMana('B'), Colors.black87);
    });

    test('returns white for "W"', () {
      expect(MagicCardUtils.getColorForMana('W'), Colors.white);
    });

    test('returns grey for unknown color', () {
      expect(MagicCardUtils.getColorForMana('X'), Colors.grey);
    });
  });

  group('MagicCardUtils.getRarityColor', () {
    test('returns grey for common', () {
      expect(MagicCardUtils.getRarityColor('common'), Colors.grey);
    });

    test('returns green for uncommon', () {
      expect(MagicCardUtils.getRarityColor('uncommon'), Colors.green);
    });

    test('returns amber for rare', () {
      expect(MagicCardUtils.getRarityColor('rare'), Colors.amber);
    });

    test('returns deepOrange for mythic', () {
      expect(MagicCardUtils.getRarityColor('mythic'), Colors.deepOrange);
    });

    test('returns deepOrange for mythic_rare', () {
      expect(MagicCardUtils.getRarityColor('mythic_rare'), Colors.deepOrange);
    });

    test('returns grey for unknown rarity', () {
      expect(MagicCardUtils.getRarityColor('special'), Colors.grey);
    });
  });

  group('MagicCardUtils.getColorsFromCard', () {
    test('returns list of colors mapped from card.colors', () {
      final card = makeCard(colors: ['R', 'U']);
      final colors = MagicCardUtils.getColorsFromCard(card);
      expect(colors, [Colors.red, Colors.blue]);
    });

    test('returns empty list when card has no colors', () {
      final card = makeCard(colors: []);
      expect(MagicCardUtils.getColorsFromCard(card), isEmpty);
    });
  });

  group('MagicCardUtils.getRarityColorFromCard', () {
    test('returns rarity color when rarity is set', () {
      final card = makeCard(rarity: 'rare');
      expect(MagicCardUtils.getRarityColorFromCard(card), Colors.amber);
    });

    test('returns grey when rarity is null', () {
      final card = makeCard(rarity: null);
      expect(MagicCardUtils.getRarityColorFromCard(card), Colors.grey);
    });
  });

  group('MagicCardUtils.getRarityAbbreviation', () {
    test('returns C for common', () {
      expect(MagicCardUtils.getRarityAbbreviation('common'), 'C');
    });

    test('returns U for uncommon', () {
      expect(MagicCardUtils.getRarityAbbreviation('uncommon'), 'U');
    });

    test('returns R for rare', () {
      expect(MagicCardUtils.getRarityAbbreviation('rare'), 'R');
    });

    test('returns M for mythic', () {
      expect(MagicCardUtils.getRarityAbbreviation('mythic'), 'M');
    });

    test('returns ? for unknown', () {
      expect(MagicCardUtils.getRarityAbbreviation('special'), '?');
    });
  });
}
