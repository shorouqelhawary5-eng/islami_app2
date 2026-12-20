// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:islami_app/main.dart';

void main() {
  testWidgets('Onboarding next and finish buttons work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const IslamiApp(showOnboarding: true));

    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Finish'), findsNothing);

    for (var page = 0; page < 4; page++) {
      await tester.tap(find.byKey(const Key('onboarding_next_button')));
      await tester.pumpAndSettle();
    }

    expect(find.text('Finish'), findsOneWidget);
    await tester.tap(find.byKey(const Key('onboarding_finish_button')));
    await tester.pumpAndSettle();

    expect(find.text('Islami'), findsOneWidget);
  });
}
