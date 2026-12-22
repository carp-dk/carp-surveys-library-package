import 'package:carp_surveys_library_example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:research_package/research_package.dart';

void main() {
  setUpAll(ResearchPackage.ensureInitialized);
  // Files which are cached in one test never finish loading in the next.
  setUp(rootBundle.clear);

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('lists the surveys in the chosen language', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await settle(tester);
    expect(find.text('WHO-5 Well-Being Index'), findsOneWidget);

    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dansk').last);
    await settle(tester);
    expect(find.text('WHO-5 Trivselsindeks'), findsOneWidget);
    expect(find.text('Spørgeskemaer'), findsOneWidget);
  });

  testWidgets('opens a survey', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await settle(tester);
    await tester.tap(find.text('WHO-5 Well-Being Index'));
    await tester.pumpAndSettle();
    expect(find.byType(RPUITask), findsOneWidget);
  });

  testWidgets('a survey of the app shows pictures', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await settle(tester);
    await tester.tap(find.text('Mood'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('NEXT'));
    await settle(tester);
    final happy = find.image(
      const AssetImage('assets/surveys/mood/media/5.png'),
    );
    await tester.tap(happy);
    await tester.pumpAndSettle();
    expect(find.text('Very good'), findsOneWidget);
    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('DONE'));
    await tester.pumpAndSettle();
    expect(find.text('total: 5'), findsOneWidget);
  });
}
