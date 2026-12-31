import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/constants/app_strings.dart';
import 'package:servora/core/theme/app_theme.dart';
import 'package:servora/repositories/user_repository.dart';
import 'package:servora/screens/profile_screen.dart';
import 'package:servora/services/auth_service.dart';
import 'package:servora/storage/session_storage.dart';

void main() {
  setUp(() async {
    AuthService.instance.setRepository(InMemoryUserRepository());
    AuthService.instance.setSessionStorage(InMemorySessionStorage());
    await AuthService.instance.register(
      fullName: 'Asha Rao',
      username: 'asha_rao',
      email: 'asha@example.com',
      phone: '9876543210',
      password: 'password123',
      confirmPassword: 'password123',
    );
    await AuthService.instance.login(
      username: 'asha_rao',
      password: 'password123',
    );
  });

  testWidgets('ProfileScreen edits and saves details, then logs out', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const ProfileScreen()),
    );

    expect(find.text('Asha Rao'), findsAtLeastNWidgets(1));
    expect(find.text('@asha_rao'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Asha K. Rao',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '9123456789',
    );

    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(AuthService.instance.currentUser?.fullName, 'Asha K. Rao');
    expect(AuthService.instance.currentUser?.phone, '9123456789');

    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();

    expect(AuthService.instance.currentUser, isNull);
    expect(find.text(AppStrings.welcomeTitle), findsOneWidget);
  });
}
