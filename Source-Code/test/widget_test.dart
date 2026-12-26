import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:measora/main.dart';
import 'package:measora/screens/measurement_detail_screen.dart';

void main() {
  testWidgets('Measora home screen renders welcome content and filters', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MeasoraApp(showOnboardingInitially: false));

    expect(find.text('Measora'), findsOneWidget);
    expect(find.text('WELCOME TO MEASORA'), findsOneWidget);
    expect(find.text('WHY IT MATTERS'), findsOneWidget);
    expect(find.text('Explore Systems'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining("TODAY'S FEATURE"),
      250,
    );
    await tester.pumpAndSettle();
    expect(find.textContaining("TODAY'S FEATURE"), findsOneWidget);

    // Cycle featured measurement.
    await tester.tap(find.text('Another'));
    await tester.pump();
    expect(find.text('FEATURED MEASUREMENT'), findsOneWidget);

    // Open detail page from the spotlight card and verify editorial sections.
    await tester.ensureVisible(find.text('Read history & cultural context'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Read history & cultural context'));
    await tester.pumpAndSettle();
    final detailScrollable = find
        .descendant(
          of: find.byType(MeasurementDetailScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    expect(find.text('Visual Guide'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Modern Comparison'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Modern Comparison'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Meaning & Definition'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Meaning & Definition'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('History'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('History'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Cultural Context'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Cultural Context'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Used in Daily Life'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Used in Daily Life'), findsOneWidget);

    // Save the measurement to the personal collection.
    await tester.tap(find.byTooltip('Save to collection'));
    await tester.pumpAndSettle();

    // Return home and open the Saved tab to verify the saved item is listed.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Saved'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Saved Collection'), findsOneWidget);
    expect(find.text('1 measurement saved'), findsOneWidget);
    expect(find.text('Recent'), findsOneWidget);
    expect(find.text('A–Z'), findsOneWidget);
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Region'), findsOneWidget);
    await tester.tap(find.text('A–Z'));
    await tester.pumpAndSettle();

    // Open the Glossary tab and verify plain-language terms render.
    await tester.tap(find.text('Glossary'));
    await tester.pumpAndSettle();
    expect(find.text('Glossary'), findsWidgets);
    expect(find.text('Abrus precatorius'), findsOneWidget);
    expect(find.text('Arthashastra'), findsOneWidget);

    // Open the Browse tab directly from Glossary.
    await tester.tap(find.text('Browse'));
    await tester.pumpAndSettle();
    expect(find.text('Length'), findsOneWidget);
    expect(find.text('Weight'), findsOneWidget);
    expect(find.text('Volume'), findsOneWidget);
    expect(find.text('Time'), findsOneWidget);

    // Filter to Time units.
    await tester.ensureVisible(find.text('Time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Time'));
    await tester.pumpAndSettle();
    expect(find.text('Time Units'), findsOneWidget);
    expect(find.text('Muhūrta'), findsOneWidget);

    // Return to Home and test searching systems by region.
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    final searchField = find.byType(TextField);
    await tester.scrollUntilVisible(
      searchField,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(searchField, 'East Asia');
    await tester.pumpAndSettle();
    expect(find.text('1 shown'), findsOneWidget);
    expect(find.text('Japanese Shaku-Kanhō'), findsOneWidget);

    // Clear search and test region tag filtering.
    await tester.enterText(searchField, '');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('South Asia').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('South Asia').first);
    await tester.pumpAndSettle();
    expect(find.text('1 shown'), findsOneWidget);
    expect(find.text('Ancient Indian (Hasta & Yojana)'), findsOneWidget);

    // Reset region tag and test historical period filter.
    await tester.tap(find.text('South Asia').first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Classical'));
    await tester.pumpAndSettle();
    expect(find.text('Classical'), findsOneWidget);
    await tester.tap(find.text('Classical'));
    await tester.pumpAndSettle();
    expect(find.text('1 shown'), findsOneWidget);
    expect(find.text('Roman Mensura'), findsOneWidget);
  });

  testWidgets('Review quiz displays question, feedback, and next button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MeasoraApp(showOnboardingInitially: false));

    final startQuiz = find.text('Start');
    await tester.scrollUntilVisible(
      startQuiz,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(startQuiz);
    await tester.pumpAndSettle();

    expect(find.text('Discovery Quiz'), findsOneWidget);
    expect(find.text('Question 1 of 5'), findsOneWidget);

    await tester.tap(find.text('From the elbow to the middle fingertip'));
    await tester.pumpAndSettle();
    expect(find.text('Correct — well done!'), findsOneWidget);
    expect(find.text('Read about Hasta'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Next Question'), 200);
    expect(find.text('Next Question'), findsOneWidget);
  });

  testWidgets('Progress tracker counts explored topics on home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MeasoraApp(showOnboardingInitially: false));

    await tester.scrollUntilVisible(
      find.text('YOUR PROGRESS'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('0 / 24 explored'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Read history & cultural context'),
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Read history & cultural context'));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('YOUR PROGRESS'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('1 / 24 explored'), findsOneWidget);
  });

  testWidgets('Onboarding flow steps through slides into Home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MeasoraApp());

    expect(find.text('EXPLORE HERITAGE'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('UNDERSTAND CONTEXT'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('LEARN & TRACK'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('WELCOME TO MEASORA'), findsOneWidget);
  });

  testWidgets('Settings screen updates theme, text size, and accessibility', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MeasoraApp(showOnboardingInitially: false));

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('APPEARANCE'), findsOneWidget);
    expect(find.text('TEXT SIZE'), findsOneWidget);
    expect(find.text('ACCESSIBILITY'), findsOneWidget);

    await tester.tap(find.text('Large'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Large (115%)'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('High Contrast'), 200);
    await tester.tap(find.text('High Contrast'));
    await tester.pumpAndSettle();
    expect(find.text('Reduce Motion'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('DATA SOURCE'), 200);
    expect(find.text('Offline Sample Dataset'), findsOneWidget);
    expect(find.text('Demo Mode'), findsOneWidget);
  });

  testWidgets('Switches between NavigationBar on phone and NavigationRail on tablet', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MeasoraApp(showOnboardingInitially: false));
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    tester.view.physicalSize = const Size(1024, 768);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Empty states guide users with helpful actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MeasoraApp(showOnboardingInitially: false));

    // Saved empty state.
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Saved'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your collection is empty'), findsOneWidget);
    expect(find.text('Browse Measurements'), findsOneWidget);
    expect(find.text('Go to Home'), findsOneWidget);

    // Return home and trigger search empty state.
    await tester.tap(find.text('Go to Home'));
    await tester.pumpAndSettle();
    final searchField = find.byType(TextField);
    await tester.scrollUntilVisible(
      searchField,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(searchField, 'zzznonexistent');
    await tester.pumpAndSettle();
    expect(find.text('No measurement systems match'), findsOneWidget);
    expect(find.text('Reset filters'), findsOneWidget);
  });
}
