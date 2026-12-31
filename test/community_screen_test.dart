import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/theme/app_theme.dart';
import 'package:servora/screens/community_screen.dart';

void main() {
  testWidgets('CommunityScreen displays discussions and author details', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const CommunityScreen()),
    );

    expect(find.text('Community'), findsOneWidget);
    expect(find.text('Asha Rao'), findsOneWidget);
    expect(
      find.text('How long did your Aadhaar address update take?'),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Certificates'));
    await tester.pumpAndSettle();

    expect(find.text('Rohan Mehta'), findsOneWidget);
    expect(find.text('Asha Rao'), findsNothing);
  });
}
