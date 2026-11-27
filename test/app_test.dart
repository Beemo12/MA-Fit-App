// Run with: flutter test
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_fit/main.dart';

Future<void> logIn(WidgetTester tester, String username, String password) async {
  await tester.pumpWidget(MAFitApp());
  await tester.enterText(find.byType(TextFormField).at(0), username);
  await tester.enterText(find.byType(TextFormField).at(1), password);
  await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a wrong password shows an error', (tester) async {
    await logIn(tester, 'user', 'wrong');
    expect(find.text('Invalid username or password'), findsOneWidget);
  });

  testWidgets('the demo login opens the home screen', (tester) async {
    await logIn(tester, 'user', 'pass');
    expect(find.text('Welcome back!'), findsOneWidget);
    // Only admins can edit the challenges
    expect(find.byIcon(Icons.edit), findsNothing);
  });

  testWidgets('admins can edit the challenges', (tester) async {
    await logIn(tester, 'admin', 'adminpass');
    expect(find.byIcon(Icons.edit), findsOneWidget);
  });

  testWidgets('logging out returns to the login screen', (tester) async {
    await logIn(tester, 'admin', 'adminpass');
    await tester.tap(find.byIcon(Icons.person).first);
    await tester.pumpAndSettle();
    expect(find.text('admin'), findsOneWidget);
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Your Mental Health Companion'), findsOneWidget);
  });
}
