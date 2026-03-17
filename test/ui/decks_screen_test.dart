import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/deck_build/view_models/deck_build_view_model.dart';
import 'package:magic/ui/decks/view_models/decks_view_model.dart';
import 'package:magic/ui/decks/widgets/deck_widget.dart';
import 'package:magic/ui/decks/widgets/decks_screen.dart';
import 'package:provider/provider.dart';

import '../../testing/fakes/repositories.dart';
import '../../testing/models/factories.dart';

void main() {
  Widget buildSubject(DecksViewModel decksViewModel) => MaterialApp(
    home: MultiProvider(
      providers: [
        ChangeNotifierProvider<DecksViewModel>.value(value: decksViewModel),
        // DeckBuildViewModel is needed for the FAB's context.read() call
        ChangeNotifierProvider<DeckBuildViewModel>(
          create: (_) =>
              DeckBuildViewModel(FakeDeckRepository(), FakeCardRepository()),
        ),
      ],
      child: DecksScreen(viewModel: decksViewModel),
    ),
  );

  group('DecksScreen', () {
    testWidgets('shows CircularProgressIndicator while loading', (
      tester,
    ) async {
      final viewModel = DecksViewModel(NeverEmitDeckRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows error message when stream emits an error', (
      tester,
    ) async {
      final viewModel = DecksViewModel(
        FakeDeckRepository(error: Exception('Firestore unavailable')),
      );
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.pumpAndSettle();
      expect(find.textContaining('Firestore unavailable'), findsOneWidget);
    });

    testWidgets('shows empty state when there are no decks', (tester) async {
      final viewModel = DecksViewModel(FakeDeckRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.pumpAndSettle();
      expect(find.text('No decks yet'), findsOneWidget);
    });

    testWidgets('shows DeckWidget for each deck', (tester) async {
      final decks = [
        makeDeck(id: 'd1', name: 'Red Aggro'),
        makeDeck(id: 'd2', name: 'Blue Control'),
      ];
      final viewModel = DecksViewModel(FakeDeckRepository(initialDecks: decks));
      await tester.pumpWidget(buildSubject(viewModel));
      await tester.pumpAndSettle();

      expect(find.byType(DeckWidget), findsNWidgets(2));
      expect(find.text('Red Aggro'), findsOneWidget);
      expect(find.text('Blue Control'), findsOneWidget);
    });

    testWidgets('shows FAB with add icon', (tester) async {
      final viewModel = DecksViewModel(FakeDeckRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('shows "My Decks" in the AppBar', (tester) async {
      final viewModel = DecksViewModel(FakeDeckRepository());
      await tester.pumpWidget(buildSubject(viewModel));
      expect(find.text('My Decks'), findsOneWidget);
    });
  });
}
