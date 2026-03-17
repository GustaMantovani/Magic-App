import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/deck_view/view_models/deck_view_view_model.dart';
import 'package:magic/ui/deck_view/widgets/deck_view_screen.dart';

import '../../testing/models/factories.dart';

void main() {
  Widget buildSubject(DeckViewViewModel viewModel) =>
      MaterialApp(home: DeckViewScreen(viewModel: viewModel));

  group('DeckViewScreen', () {
    testWidgets('shows deck name in the AppBar', (tester) async {
      final vm = DeckViewViewModel(makeDeck(name: 'Blue Control'));
      await tester.pumpWidget(buildSubject(vm));
      expect(find.text('Blue Control'), findsOneWidget);
    });

    testWidgets('shows total card count chip', (tester) async {
      final deck = makeDeck(
        cards: [
          makeDeckCard(quantity: 4),
          makeDeckCard(
            card: makeCard(id: 'c2', name: 'Island'),
            quantity: 20,
          ),
        ],
      );
      final vm = DeckViewViewModel(deck);
      await tester.pumpWidget(buildSubject(vm));
      expect(find.text('24 cards'), findsOneWidget);
    });

    testWidgets('shows unique card count chip', (tester) async {
      final deck = makeDeck(
        cards: [
          makeDeckCard(quantity: 4),
          makeDeckCard(
            card: makeCard(id: 'c2', name: 'Island'),
            quantity: 20,
          ),
        ],
      );
      final vm = DeckViewViewModel(deck);
      await tester.pumpWidget(buildSubject(vm));
      expect(find.text('2 unique'), findsOneWidget);
    });

    testWidgets('shows empty state message when deck has no cards', (
      tester,
    ) async {
      final vm = DeckViewViewModel(makeDeck());
      await tester.pumpWidget(buildSubject(vm));
      expect(find.text('No cards in this deck'), findsOneWidget);
    });

    testWidgets('shows type section headers grouped by card type', (
      tester,
    ) async {
      // Use typeLines with "—" so the parsed type header differs from the
      // full typeLine shown in the ListTile subtitle, keeping each text unique.
      final deck = makeDeck(
        cards: [
          makeDeckCard(
            card: makeCard(id: 'c1', name: 'Bolt', typeLine: 'Instant — Spell'),
            quantity: 4,
          ),
          makeDeckCard(
            card: makeCard(
              id: 'c2',
              name: 'Goblin Guide',
              typeLine: 'Creature — Goblin Scout',
            ),
            quantity: 4,
          ),
        ],
      );
      final vm = DeckViewViewModel(deck);
      await tester.pumpWidget(buildSubject(vm));

      // Section headers (parsed type before "—")
      expect(find.text('Instant'), findsOneWidget);
      expect(find.text('Creature'), findsOneWidget);
    });

    testWidgets('shows card names inside the list', (tester) async {
      final deck = makeDeck(
        cards: [
          makeDeckCard(
            card: makeCard(id: 'c1', name: 'Bolt'),
            quantity: 4,
          ),
          makeDeckCard(
            card: makeCard(id: 'c2', name: 'Island', typeLine: 'Basic Land'),
            quantity: 20,
          ),
        ],
      );
      final vm = DeckViewViewModel(deck);
      await tester.pumpWidget(buildSubject(vm));

      expect(find.text('Bolt'), findsOneWidget);
      expect(find.text('Island'), findsOneWidget);
    });

    testWidgets('shows quantity badge for each card entry', (tester) async {
      final deck = makeDeck(
        cards: [
          makeDeckCard(
            card: makeCard(id: 'c1', name: 'Bolt'),
            quantity: 4,
          ),
        ],
      );
      final vm = DeckViewViewModel(deck);
      await tester.pumpWidget(buildSubject(vm));
      expect(find.text('4'), findsOneWidget);
    });
  });
}
