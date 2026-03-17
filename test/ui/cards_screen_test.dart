import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/cards/view_models/cards_view_model.dart';
import 'package:magic/ui/cards/widgets/cards_screen.dart';
import 'package:magic/ui/core/ui/card_widget.dart';
import 'package:provider/provider.dart';

import '../../testing/fakes/repositories.dart';
import '../../testing/models/factories.dart';

void main() {
  Widget buildSubject(CardsViewModel viewModel) => MaterialApp(
    home: ChangeNotifierProvider<CardsViewModel>.value(
      value: viewModel,
      child: Scaffold(body: CardsScreen(viewModel: viewModel)),
    ),
  );

  group('CardsScreen', () {
    testWidgets('shows CircularProgressIndicator while loading', (
      tester,
    ) async {
      final viewModel = CardsViewModel(SlowFakeCardRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows error message when load fails', (tester) async {
      final viewModel = CardsViewModel(
        FakeCardRepository(error: Exception('Network error')),
      );
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.pumpAndSettle();
      expect(find.textContaining('Network error'), findsOneWidget);
    });

    testWidgets('shows Retry button on error', (tester) async {
      final viewModel = CardsViewModel(
        FakeCardRepository(error: Exception('fail')),
      );
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(ElevatedButton, 'Retry'), findsOneWidget);
    });

    testWidgets(
      'shows "Search for cards" when loaded with no cards and no query',
      (tester) async {
        final viewModel = CardsViewModel(FakeCardRepository());
        await tester.pumpWidget(buildSubject(viewModel));
        await tester.pumpAndSettle();
        expect(find.text('Search for cards'), findsOneWidget);
      },
    );

    testWidgets('shows "No cards found" when search returns empty results', (
      tester,
    ) async {
      final viewModel = CardsViewModel(FakeCardRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.pumpAndSettle();

      // Trigger a search so searchQuery != ''
      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(find.text('No cards found'), findsOneWidget);
    });

    testWidgets('shows card grid when cards are loaded', (tester) async {
      final cards = [
        makeCard(id: 'c1', name: 'Bolt'),
        makeCard(id: 'c2', name: 'Counterspell', typeLine: 'Instant'),
      ];
      final viewModel = CardsViewModel(FakeCardRepository(cards: cards));
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.pumpAndSettle();

      expect(find.byType(MagicCardWidget), findsNWidgets(2));
      expect(find.text('Bolt'), findsOneWidget);
      expect(find.text('Counterspell'), findsOneWidget);
    });

    testWidgets('shows search bar', (tester) async {
      final viewModel = CardsViewModel(FakeCardRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('shows clear button when search field has text', (
      tester,
    ) async {
      final viewModel = CardsViewModel(FakeCardRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.enterText(find.byType(TextField), 'dragon');
      await tester.pump();
      expect(find.byIcon(Icons.clear), findsOneWidget);
    });
  });
}
