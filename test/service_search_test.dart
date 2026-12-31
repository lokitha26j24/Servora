import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/theme/app_theme.dart';
import 'package:servora/repositories/user_repository.dart';
import 'package:servora/screens/home_screen.dart';
import 'package:servora/services/auth_service.dart';
import 'package:servora/storage/session_storage.dart';

void main() {
  setUp(() {
    AuthService.instance.setRepository(InMemoryUserRepository());
    AuthService.instance.setSessionStorage(InMemorySessionStorage());
  });

  testWidgets('global search finds service and navigates to detail', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const HomeScreen()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Search services'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Search all civic services'),
      'passport-size photograph',
    );
    await tester.pump();

    expect(find.text('PAN Card Services'), findsWidgets);

    await tester.tap(find.text('PAN Card Services').first);
    await tester.pumpAndSettle();

    expect(find.text('PAN Card Services'), findsWidgets);
    expect(find.text('Eligibility'), findsOneWidget);
  });
}
