import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/app/app.dart';
import 'package:servora/core/constants/app_strings.dart';
import 'package:servora/repositories/user_repository.dart';
import 'package:servora/services/auth_service.dart';
import 'package:servora/storage/session_storage.dart';

void main() {
  setUp(() {
    AuthService.instance.setRepository(InMemoryUserRepository());
    AuthService.instance.setSessionStorage(InMemorySessionStorage());
  });
  testWidgets('SplashScreen displays branding and navigates to WelcomeScreen', (
    tester,
  ) async {
    await tester.pumpWidget(const ServoraApp());

    expect(find.byIcon(Icons.account_balance_rounded), findsOneWidget);
    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.appTagline), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.welcomeTitle), findsOneWidget);
    expect(find.text(AppStrings.welcomeIntro), findsOneWidget);
    expect(find.text(AppStrings.login), findsOneWidget);
    expect(find.text(AppStrings.register), findsOneWidget);
  });

  testWidgets('WelcomeScreen navigates to HomeScreen as guest', (tester) async {
    await tester.pumpWidget(const ServoraApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.continueAsGuest));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.homeSubtitle), findsOneWidget);
  });

  testWidgets('RegisterScreen validates required fields', (tester) async {
    await tester.pumpWidget(const ServoraApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.register));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter a username'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your phone number'), findsOneWidget);
    expect(find.text('Please enter a password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
  });

  testWidgets('LoginScreen validates fields and navigates to HomeScreen', (
    tester,
  ) async {
    AuthService.instance.setRepository(InMemoryUserRepository());
    await AuthService.instance.register(
      fullName: 'Citizen One',
      username: 'citizen_01',
      email: 'citizen@example.com',
      phone: '9876543210',
      password: 'secure123',
      confirmPassword: 'secure123',
    );

    await tester.pumpWidget(const ServoraApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.login));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.login));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your username'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Username'),
      'citizen_01',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'secure123',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.login));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Citizen One'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Service Categories'), findsOneWidget);
    expect(find.text('Aadhaar Services'), findsOneWidget);
    expect(find.text('PAN Card Services'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Voter ID Services'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Voter ID Services'), findsOneWidget);

    await tester.ensureVisible(find.text('Aadhaar Services'));
    await tester.tap(find.text('Aadhaar Services'));
    await tester.pumpAndSettle();

    expect(find.text('Eligibility'), findsOneWidget);
    expect(find.text('Required Documents'), findsOneWidget);
    expect(find.text('Procedure'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Official Link'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Official Link'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Apply Now'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Apply Now'), findsOneWidget);

    await tester.tap(find.text('Apply Now'));
    await tester.pumpAndSettle();

    expect(find.text('Check Eligibility'), findsOneWidget);
    expect(find.text('Follow Procedure'), findsOneWidget);
    expect(find.text('Submit on Official Portal'), findsOneWidget);
  });
}
