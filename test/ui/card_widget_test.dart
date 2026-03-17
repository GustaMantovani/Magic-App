import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/domain/models/card.dart' as magic;
import 'package:magic/ui/core/ui/card_widget.dart';

import '../../testing/models/factories.dart';

void main() {
  Widget buildSubject(magic.Card card, {VoidCallback? onTap}) => MaterialApp(
    home: Scaffold(
      body: SizedBox(
        width: 220,
        height: 500,
        child: MagicCardWidget(card: card, onTap: onTap),
      ),
    ),
  );

  group('MagicCardWidget', () {
    testWidgets('renders the card name', (tester) async {
      await tester.pumpWidget(buildSubject(makeCard(name: 'Counterspell')));
      expect(find.text('Counterspell'), findsOneWidget);
    });

    testWidgets('renders the type line', (tester) async {
      await tester.pumpWidget(
        buildSubject(makeCard(typeLine: 'Legendary Creature — Dragon')),
      );
      expect(find.text('Legendary Creature — Dragon'), findsOneWidget);
    });

    testWidgets('renders mana cost chip when manaCost is present', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject(makeCard(manaCost: '{2}{U}')));
      expect(find.text('{2}{U}'), findsOneWidget);
    });

    testWidgets('hides mana cost chip when manaCost is null', (tester) async {
      await tester.pumpWidget(buildSubject(makeCard(manaCost: null)));
      expect(find.text('{R}'), findsNothing);
    });

    testWidgets('hides mana cost chip when manaCost is empty', (tester) async {
      await tester.pumpWidget(buildSubject(makeCard(manaCost: '')));
      expect(find.text(''), findsNothing);
    });

    testWidgets('shows placeholder icon when imageUrl is null', (tester) async {
      await tester.pumpWidget(buildSubject(makeCard(imageUrl: null)));
      expect(find.byIcon(Icons.auto_awesome), findsOneWidget);
    });

    testWidgets('renders rarity badge with first letter uppercased', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject(makeCard(rarity: 'rare')));
      expect(find.text('R'), findsOneWidget);
    });

    testWidgets('renders mythic rarity badge as M', (tester) async {
      await tester.pumpWidget(buildSubject(makeCard(rarity: 'mythic')));
      expect(find.text('M'), findsOneWidget);
    });

    testWidgets('hides rarity badge when rarity is null', (tester) async {
      await tester.pumpWidget(buildSubject(makeCard(rarity: null)));
      // No single-letter badge should appear
      expect(find.text('C'), findsNothing);
      expect(find.text('R'), findsNothing);
    });

    testWidgets('calls onTap when widget is tapped', (tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        buildSubject(makeCard(), onTap: () => tapped = true),
      );
      await tester.tap(find.byType(InkWell).first);
      expect(tapped, isTrue);
    });
  });
}
