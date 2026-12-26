import 'package:flutter_test/flutter_test.dart';
import 'package:measora/main.dart';

void main() {
  testWidgets('Measora home screen renders welcome content and filters', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MeasoraApp());

    expect(find.text('Measora'), findsOneWidget);
    expect(find.text('WELCOME TO MEASORA'), findsOneWidget);
    expect(find.text('Explore Systems'), findsOneWidget);
    expect(find.text('UNIT SPOTLIGHT'), findsOneWidget);
    expect(find.text('1 Hasta'), findsOneWidget);

    // Cycle spotlight unit.
    await tester.tap(find.text('Another'));
    await tester.pump();
    expect(find.text('1 Royal Cubit'), findsOneWidget);

    // Scroll to category chips and filter to Navigation systems.
    await tester.scrollUntilVisible(
      find.text('Traditional Systems'),
      250,
    );
    await tester.drag(find.text('All'), const Offset(-300, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Navigation'));
    await tester.pumpAndSettle();
    expect(find.text('1 shown'), findsOneWidget);
    expect(find.text('Traditional Maritime'), findsOneWidget);
  });
}
