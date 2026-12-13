import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('switches between sign-in and registration forms',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byKey(const ValueKey('name-field')), findsNothing);

    await tester.tap(find.text('Create account').first);
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.byKey(const ValueKey('name-field')), findsOneWidget);
    expect(find.byKey(const ValueKey('confirm-password-field')), findsOneWidget);
  });

  testWidgets('validates required fields before signing in',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final signInButton = find.widgetWithText(FilledButton, 'Sign in');
    await tester.ensureVisible(signInButton);
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your password').last, findsOneWidget);
  });
}
