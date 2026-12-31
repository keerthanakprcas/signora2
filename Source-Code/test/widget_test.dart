import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:signora_legal_awareness/core/theme/app_theme.dart';
import 'package:signora_legal_awareness/providers/bookmark_provider.dart';
import 'package:signora_legal_awareness/screens/auth_screen.dart';
import 'package:signora_legal_awareness/screens/emergency_screen.dart';
import 'package:signora_legal_awareness/screens/main_navigation_screen.dart';
import 'package:signora_legal_awareness/screens/quiz_screen.dart';

void main() {
  testWidgets('Bottom navigation switches between all 5 sections',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const MainNavigationScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Signora'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Articles'), findsOneWidget);

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.text('Traffic Signs'), findsOneWidget);

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('No saved items yet'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Learning Progress'), findsOneWidget);
  });

  test('BookmarkProvider toggles and removes bookmarks', () {
    final provider = BookmarkProvider.instance;
    const item = BookmarkItem(
      id: 'test-1',
      title: 'Know Your Rights',
      subtitle: 'Constitutional protections',
      category: 'Rights',
      icon: Icons.gavel_rounded,
    );

    provider.toggleBookmark(item);
    expect(provider.isBookmarked('test-1'), isTrue);

    provider.removeBookmark('test-1');
    expect(provider.isBookmarked('test-1'), isFalse);
  });

  testWidgets('QuizScreen displays question and options',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const QuizScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Legal & Safety Quiz'), findsOneWidget);
    expect(find.textContaining('Question 1 of'), findsOneWidget);
  });

  testWidgets('EmergencyScreen displays helplines and guidance',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const EmergencyScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('112'), findsOneWidget);
    expect(find.text('Unified Emergency'), findsOneWidget);
    expect(find.text('Step-by-Step Guidance'), findsOneWidget);
  });

  testWidgets('AuthScreen validates empty email and short password',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const AuthScreen(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pump();

    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Password must be at least 6 characters'), findsOneWidget);
  });
}
