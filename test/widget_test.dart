import 'package:diamond_hands_assessment/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App smoke test – watchlist page renders', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DiamondHandsApp());
    // Allow the initial BLoC load (300 ms delay) to complete.
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // The app bar title should be visible.
    expect(find.text('Watchlist'), findsOneWidget);
  });
}
