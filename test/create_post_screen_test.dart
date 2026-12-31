import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servora/core/theme/app_theme.dart';
import 'package:servora/repositories/community_post_repository.dart';
import 'package:servora/screens/community_screen.dart';

void main() {
  testWidgets('CreatePostScreen validates fields and persists post', (
    tester,
  ) async {
    final repo = InMemoryCommunityPostRepository();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: CommunityScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('New Post'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publish Post'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a post title'), findsOneWidget);
    expect(find.text('Please enter a description'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'Passport renewal tips',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Description'),
      'Book an early morning appointment slot for faster verification.',
    );

    await tester.tap(find.text('Publish Post'));
    await tester.pumpAndSettle();

    expect(find.text('Passport renewal tips'), findsOneWidget);
    final saved = await repo.listAll();
    expect(saved.length, 1);
    expect(saved.first.title, 'Passport renewal tips');
  });
}
