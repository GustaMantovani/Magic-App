import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/decks/widgets/deck_widget.dart';

import '../../testing/models/factories.dart';

void main() {
  Widget buildSubject({
    required String deckName,
    List<dynamic> deckCards = const [],
    VoidCallback? onTap,
    VoidCallback? onEdit,
    VoidCallback? onDelete,
  }) {
    final deck = makeDeck(name: deckName, cards: deckCards.cast());
    return MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 300,
          height: 320,
          child: DeckWidget(
            deck: deck,
            onTap: onTap,
            onEdit: onEdit,
            onDelete: onDelete,
          ),
        ),
      ),
    );
  }

  group('DeckWidget', () {
    testWidgets('renders the deck name', (tester) async {
      await tester.pumpWidget(buildSubject(deckName: 'Red Aggro'));
      expect(find.text('Red Aggro'), findsOneWidget);
    });

    testWidgets('renders total card count', (tester) async {
      final cards = [
        makeDeckCard(quantity: 4),
        makeDeckCard(
          card: makeCard(id: 'c2', name: 'Bolt'),
          quantity: 2,
        ),
      ];
      await tester.pumpWidget(buildSubject(deckName: 'Deck', deckCards: cards));
      expect(find.text('6 cards'), findsOneWidget);
    });

    testWidgets('uses singular "card" when total is 1', (tester) async {
      await tester.pumpWidget(
        buildSubject(deckName: 'Deck', deckCards: [makeDeckCard(quantity: 1)]),
      );
      expect(find.text('1 card'), findsOneWidget);
    });

    testWidgets('renders unique card count', (tester) async {
      final cards = [
        makeDeckCard(quantity: 4),
        makeDeckCard(
          card: makeCard(id: 'c2', name: 'Bolt'),
          quantity: 4,
        ),
      ];
      await tester.pumpWidget(buildSubject(deckName: 'Deck', deckCards: cards));
      expect(find.text('2 unique cards'), findsOneWidget);
    });

    testWidgets('uses singular "card" for unique count when 1', (tester) async {
      await tester.pumpWidget(
        buildSubject(deckName: 'Deck', deckCards: [makeDeckCard(quantity: 4)]),
      );
      expect(find.text('1 unique card'), findsOneWidget);
    });

    testWidgets('shows edit icon when onEdit is provided', (tester) async {
      await tester.pumpWidget(buildSubject(deckName: 'Deck', onEdit: () {}));
      expect(find.byIcon(Icons.edit), findsOneWidget);
    });

    testWidgets('hides edit icon when onEdit is null', (tester) async {
      await tester.pumpWidget(buildSubject(deckName: 'Deck'));
      expect(find.byIcon(Icons.edit), findsNothing);
    });

    testWidgets('shows delete icon when onDelete is provided', (tester) async {
      await tester.pumpWidget(buildSubject(deckName: 'Deck', onDelete: () {}));
      expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    });

    testWidgets('hides delete icon when onDelete is null', (tester) async {
      await tester.pumpWidget(buildSubject(deckName: 'Deck'));
      expect(find.byIcon(Icons.delete_outline), findsNothing);
    });

    testWidgets('calls onTap when card is tapped', (tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        buildSubject(deckName: 'Deck', onTap: () => tapped = true),
      );
      await tester.tap(find.byType(InkWell).first);
      expect(tapped, isTrue);
    });

    testWidgets('calls onEdit when edit button is pressed', (tester) async {
      bool called = false;
      await tester.pumpWidget(
        buildSubject(deckName: 'Deck', onEdit: () => called = true),
      );
      await tester.tap(find.byIcon(Icons.edit));
      expect(called, isTrue);
    });

    testWidgets('calls onDelete when delete button is pressed', (tester) async {
      bool called = false;
      await tester.pumpWidget(
        buildSubject(deckName: 'Deck', onDelete: () => called = true),
      );
      await tester.tap(find.byIcon(Icons.delete_outline));
      expect(called, isTrue);
    });
  });
}
