import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/core/ui/error_screen.dart';

void main() {
  Widget buildSubject({
    String title = 'Something went wrong',
    String? message,
    VoidCallback? onRetry,
    String retryButtonLabel = 'Retry',
  }) => MaterialApp(
    home: ErrorScreen(
      title: title,
      message: message,
      onRetry: onRetry,
      retryButtonLabel: retryButtonLabel,
    ),
  );

  group('ErrorScreen', () {
    testWidgets('renders the title', (tester) async {
      await tester.pumpWidget(buildSubject(title: 'Auth Error'));
      expect(find.text('Auth Error'), findsOneWidget);
    });

    testWidgets('renders message when provided', (tester) async {
      await tester.pumpWidget(buildSubject(message: 'No internet connection'));
      expect(find.text('No internet connection'), findsOneWidget);
    });

    testWidgets('hides message when null', (tester) async {
      await tester.pumpWidget(buildSubject());
      expect(find.text('No internet connection'), findsNothing);
    });

    testWidgets('renders the default error icon', (tester) async {
      await tester.pumpWidget(buildSubject());
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('renders a custom icon when provided', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ErrorScreen(title: 'Error', icon: Icons.wifi_off),
        ),
      );
      expect(find.byIcon(Icons.wifi_off), findsOneWidget);
    });

    testWidgets('shows retry button when onRetry is provided', (tester) async {
      await tester.pumpWidget(buildSubject(onRetry: () {}));
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('hides retry button when onRetry is null', (tester) async {
      await tester.pumpWidget(buildSubject());
      expect(find.byType(ElevatedButton), findsNothing);
    });

    testWidgets('uses custom retry button label', (tester) async {
      await tester.pumpWidget(
        buildSubject(onRetry: () {}, retryButtonLabel: 'Try again'),
      );
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('calls onRetry when retry button is pressed', (tester) async {
      bool retried = false;
      await tester.pumpWidget(buildSubject(onRetry: () => retried = true));
      await tester.tap(find.byType(ElevatedButton));
      expect(retried, isTrue);
    });
  });
}
