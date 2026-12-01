import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:flutter/services.dart';

void main() {
  testWidgets('Basic app loading test', (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.pumpAndSettle();
    expect(find.text('Southsea Cinema'), findsOneWidget);
  });

  setUp(() {
    rootBundle.clear();
  });

  group('App smoke tests', () {
    testWidgets(
      'App loads and displays home screen',
      (WidgetTester tester) async {
        await tester.pumpWidget(const SouthseaCinemaApp());

        expect(find.text('Southsea Cinema'), findsOneWidget);
      },
    );

    testWidgets('Display movie cards', (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      expect(find.text('Spirited Away'), findsOneWidget);
      expect(find.text('Akira'), findsOneWidget);
    });

    testWidgets('Show booking buttons', (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      expect(find.text('Book Now'), findsWidgets);
    });

    testWidgets('Missing movie poster is handled correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(find.text('Nonexistent movie'), 150);
      await tester.pumpAndSettle();
      expect(find.text('Image unavailable'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('tapping order navigates to MovieListing with selected movie',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.pumpAndSettle();
    // Tap the first "Book Now" button
    await tester.tap(find.text('Book Now').first);
    await tester.pumpAndSettle();

    // Verify that we navigated to the MovieListing screen
    expect(find.text('Spirited Away'), findsOneWidget);
  });

  testWidgets('Full booking flow', (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.pumpAndSettle();
    // Tap the first "Book Now" button
    await tester.tap(find.text('Book Now').first);
    await tester.pumpAndSettle();

    // Select a quantity of tickets
    await tester.tap(find.text('Add to Order'));
    await tester.pumpAndSettle();

    // Verify that we navigated to the MovieListing screen
    expect(find.text('Spirited Away'), findsOneWidget);

    // Verify that the booking confirmation message is displayed
    expect(find.textContaining('You have added'), findsOneWidget);
  });
}
