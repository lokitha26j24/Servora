import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/theme/app_theme.dart';
import 'package:servora/widgets/personal_details_form.dart';

void main() {
  testWidgets('PersonalDetailsForm validates fields before submitting', (
    tester,
  ) async {
    PersonalDetailsData? submitted;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: PersonalDetailsForm(onSubmit: (data) => submitted = data),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Submit Application'));
    await tester.pumpAndSettle();

    expect(submitted, isNull);
    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your date of birth'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your phone number'), findsOneWidget);
    expect(find.text('Please enter your address'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Asha Rao',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Date of Birth (DD/MM/YYYY)'),
      '12/05/1995',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'asha@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '9876543210',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Residential Address'),
      '42 Civic Center Road, Bengaluru',
    );

    await tester.tap(find.text('Submit Application'));
    await tester.pumpAndSettle();

    expect(submitted?.fullName, 'Asha Rao');
    expect(submitted?.dateOfBirth, '12/05/1995');
  });
}
