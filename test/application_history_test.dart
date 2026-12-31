import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/theme/app_theme.dart';
import 'package:servora/models/civic_service.dart';
import 'package:servora/repositories/application_repository.dart';
import 'package:servora/screens/application_history_screen.dart';
import 'package:servora/services/application_service.dart';
import 'package:servora/widgets/personal_details_form.dart';

void main() {
  setUp(() {
    ApplicationService.instance.setRepository(InMemoryApplicationRepository());
  });

  testWidgets('ApplicationHistoryScreen displays saved applications', (
    tester,
  ) async {
    final saved = await ApplicationService.instance.submit(
      service: CivicService.samples.first,
      details: const PersonalDetailsData(
        fullName: 'Asha Rao',
        dateOfBirth: '12/05/1995',
        email: 'asha@example.com',
        phone: '9876543210',
        address: '42 Civic Center Road, Bengaluru',
      ),
      username: 'guest',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const ApplicationHistoryScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Aadhaar Services'), findsOneWidget);
    expect(find.text('Reference: ${saved.referenceNumber}'), findsOneWidget);
    expect(find.text('Submitted'), findsOneWidget);
  });
}
