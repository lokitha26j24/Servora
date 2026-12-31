import 'package:flutter_test/flutter_test.dart';
import 'package:servora/app/app.dart';
import 'package:servora/core/constants/app_strings.dart';

void main() {
  testWidgets('HomeScreen displays Servora branding', (tester) async {
    await tester.pumpWidget(const ServoraApp());

    expect(find.text(AppStrings.homeTitle), findsWidgets);
    expect(find.text(AppStrings.homeSubtitle), findsOneWidget);
  });
}
