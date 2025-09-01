import 'package:flutter/material.dart'; // ✅ penting supaya Key dikenali
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing_project/login_form.dart';

void main() {
  testWidgets('App starts with LoginForm', (WidgetTester tester) async {
    await tester.pumpWidget(LoginForm());

    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);
  });
}
