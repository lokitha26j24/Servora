import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/theme/app_theme.dart';
import 'package:servora/repositories/application_repository.dart';
import 'package:servora/screens/application_tracking_screen.dart';
import 'package:servora/services/application_service.dart';

void main() {
  setUp(() {
    ApplicationService.instance.setRepository(InMemoryApplicationRepository());
  });

  testWidgets(
    'ApplicationTrackingScreen shows demo notice and sample entries',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const ApplicationTrackingScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Demo notice: Application statuses'),
        findsOneWidget,
      );
      expect(find.text('Reference: SRV-DEMO-000101'), findsOneWidget);
      expect(find.text('Under Review (Demo)'), findsOneWidget);
      expect(find.text('Approved (Demo)'), findsOneWidget);
    },
  );
}
