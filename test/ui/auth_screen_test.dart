import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic/ui/authentication/view_models/auth_view_model.dart';
import 'package:magic/ui/authentication/widgets/auth_screen.dart';
import 'package:provider/provider.dart';

import '../../testing/fakes/repositories.dart';

void main() {
  late AuthViewModel viewModel;

  setUp(() {
    viewModel = AuthViewModel(FakeAuthRepository());
  });

  // AuthScreen needs enough screen width to avoid overflow in the toggle row.
  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Widget buildSubject() => MaterialApp(
    home: ChangeNotifierProvider<AuthViewModel>.value(
      value: viewModel,
      child: const AuthScreen(),
    ),
  );

  // Login mode:  0 = Email, 1 = Password
  // Register mode: 0 = Name, 1 = Email, 2 = Password, 3 = Confirm Password
  Future<void> enterText(WidgetTester tester, int fieldIndex, String text) =>
      tester.enterText(find.byType(TextFormField).at(fieldIndex), text);

  group('AuthScreen — login mode', () {
    testWidgets('shows "Welcome Back" by default', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      expect(find.text('Welcome Back'), findsOneWidget);
    });

    testWidgets('shows Login submit button', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
    });

    testWidgets('shows Register toggle link', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      expect(find.widgetWithText(TextButton, 'Register'), findsOneWidget);
    });

    testWidgets('shows loading indicator when isRunning is true', (
      tester,
    ) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      viewModel.isRunning = true;
      viewModel.notifyListeners();
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Signing In...'), findsOneWidget);
    });

    testWidgets('shows email validation error for empty email', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();
      expect(find.text('Please enter your email'), findsOneWidget);
    });

    testWidgets('shows email validation error for invalid format', (
      tester,
    ) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await enterText(tester, 0, 'not-an-email');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();
      expect(find.text('Please enter a valid email'), findsOneWidget);
    });

    testWidgets('shows password validation error for empty password', (
      tester,
    ) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await enterText(tester, 0, 'user@test.com');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();
      expect(find.text('Please enter your password'), findsOneWidget);
    });

    testWidgets('shows error for password shorter than 6 characters', (
      tester,
    ) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await enterText(tester, 0, 'user@test.com');
      await enterText(tester, 1, 'Ab1');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();
      expect(
        find.text('Password must be at least 6 characters long'),
        findsOneWidget,
      );
    });

    testWidgets('shows error when password has no letter', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await enterText(tester, 0, 'user@test.com');
      await enterText(tester, 1, '123456');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();
      expect(
        find.text('Password must contain at least one letter'),
        findsOneWidget,
      );
    });

    testWidgets('shows error when password has no number', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await enterText(tester, 0, 'user@test.com');
      await enterText(tester, 1, 'abcdef');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();
      expect(
        find.text('Password must contain at least one number'),
        findsOneWidget,
      );
    });
  });

  group('AuthScreen — register mode', () {
    Future<void> switchToRegister(WidgetTester tester) async {
      await tester.tap(find.widgetWithText(TextButton, 'Register'));
      await tester.pump();
    }

    testWidgets('shows "Create Your Account" after toggling', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await switchToRegister(tester);
      expect(find.text('Create Your Account'), findsOneWidget);
    });

    testWidgets('shows Create Account submit button', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await switchToRegister(tester);
      expect(
        find.widgetWithText(ElevatedButton, 'Create Account'),
        findsOneWidget,
      );
    });

    testWidgets('shows "Creating Account..." text when loading', (
      tester,
    ) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await switchToRegister(tester);
      viewModel.isRunning = true;
      viewModel.notifyListeners();
      await tester.pump();
      expect(find.text('Creating Account...'), findsOneWidget);
    });

    testWidgets('shows error for name shorter than 5 characters', (
      tester,
    ) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await switchToRegister(tester);
      await enterText(tester, 0, 'Jo');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Create Account'));
      await tester.pump();
      expect(
        find.text('Name must have more than five characters'),
        findsOneWidget,
      );
    });

    testWidgets('shows error when passwords do not match', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await switchToRegister(tester);
      await enterText(tester, 0, 'ValidName');
      await enterText(tester, 1, 'user@test.com');
      await enterText(tester, 2, 'Pass123');
      await enterText(tester, 3, 'Diff123');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Create Account'));
      await tester.pump();
      expect(find.text('Passwords do not match'), findsOneWidget);
    });

    testWidgets('toggles back to login mode', (tester) async {
      setPhoneSize(tester);
      await tester.pumpWidget(buildSubject());
      await switchToRegister(tester);
      await tester.tap(find.widgetWithText(TextButton, 'Login'));
      await tester.pump();
      expect(find.text('Welcome Back'), findsOneWidget);
    });
  });
}
