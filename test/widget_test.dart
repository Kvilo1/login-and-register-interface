import 'package:dsw56002/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Login view displays Sign in and Sign up', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isLoggedIn: false));

    // The login screen has a title and a button labeled 'Sign in' (2 occurrences)
    expect(find.text('Sign in'), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);
  });
}
