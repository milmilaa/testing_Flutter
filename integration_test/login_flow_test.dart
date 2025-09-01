import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:flutter_testing_project/main.dart'; // pastikan MyApp ada di sini

void main() {
  // Inisialisasi integration test
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets("Login Flow Test", (WidgetTester tester) async {
    // Jalankan aplikasi
    await tester.pumpWidget(const MyApp());

    // Cari field email
    final emailField = find.byKey(const Key('emailField'));
    expect(emailField, findsOneWidget); // pastikan ketemu
    await tester.enterText(emailField, 'test@example.com');

    // Cari field password
    final passwordField = find.byKey(const Key('passwordField'));
    expect(passwordField, findsOneWidget); // pastikan ketemu
    await tester.enterText(passwordField, '123456');

    // Cari tombol login
    final loginButton = find.byKey(const Key('loginButton'));
    expect(loginButton, findsOneWidget); // pastikan ketemu
    await tester.tap(loginButton);

    // Tunggu animasi/navigation selesai
    await tester.pumpAndSettle();

    // Verifikasi hasil login berhasil
    expect(find.text("Welcome"), findsOneWidget);
  });
}
