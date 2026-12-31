import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/app/app.dart';
import 'package:servora/core/constants/app_strings.dart';

void main() {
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
}
