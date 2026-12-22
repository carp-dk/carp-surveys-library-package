// Material moved to its own package in Flutter 3.47, but this package supports
// older versions of Flutter as well.
// ignore_for_file: deprecated_member_use

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:carp_themes_package/carp_themes_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:research_package/research_package.dart';

import '../support/app_survey.dart';

/// Fills in surveys in the real user interface of Research Package.
///
/// Checks the texts of pages instead of their titles, which older versions of
/// Research Package do not show.
void main() {
  setUpAll(ResearchPackage.ensureInitialized);

  /// Shows [survey] and returns the list its result will be added to.
  Future<List<RPTaskResult>> show(
    WidgetTester tester,
    Survey survey, {
    String language = 'en',
  }) async {
    // Wider than a phone, as the letters of the test font are, too.
    tester.view.physicalSize = const Size(600, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final results = <RPTaskResult>[];
    final bundle = AppBundle();
    final texts = RPLocalizationsDelegate(
      loaders: [
        SurveyLocalizationLoader(surveys: [survey], bundle: bundle),
      ],
    );
    await tester.runAsync(() async {
      await tester.pumpWidget(
        DefaultAssetBundle(
          bundle: bundle,
          child: MaterialApp(
            theme: carpTheme,
            locale: Locale(language),
            supportedLocales: const [Locale('en'), Locale('da')],
            localizationsDelegates: [
              texts,
              ...GlobalMaterialLocalizations.delegates,
            ],
            home: RPUITask(task: survey.createTask(), onSubmit: results.add),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pumpAndSettle();
    return results;
  }

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
  }

  testWidgets('WHO-5 can be filled in and scored', (tester) async {
    final results = await show(tester, CarpSurveys.who5);
    expect(find.textContaining('each of the five statements'), findsOne);
    await tap(tester, 'NEXT');
    for (var item = 1; item <= 5; item++) {
      await tap(tester, 'Most of the time');
      await tap(tester, 'NEXT');
    }
    expect(find.text('Thank you for filling out the survey!'), findsOneWidget);
    await tap(tester, 'DONE');
    expect(CarpSurveys.who5.score(results.single)?.total, 80);
  });

  testWidgets('texts are in the language of the app', (tester) async {
    await show(tester, CarpSurveys.who5, language: 'da');
    expect(find.textContaining('hvert af de 5 udsagn'), findsOne);
  });

  testWidgets('a non-drinker skips to question 9 of AUDIT', (tester) async {
    final results = await show(tester, CarpSurveys.audit);
    await tap(tester, 'NEXT');
    await tap(tester, 'Never');
    await tap(tester, 'NEXT');
    expect(find.textContaining('been injured'), findsOneWidget);
    await tap(tester, 'No');
    await tap(tester, 'NEXT');
    await tap(tester, 'Yes, but not in the last year');
    await tap(tester, 'NEXT');
    await tap(tester, 'DONE');
    expect(CarpSurveys.audit.score(results.single)?.total, 2);
  });

  testWidgets('IPAQ takes hours and minutes, and skips "0 days"', (
    tester,
  ) async {
    final results = await show(tester, CarpSurveys.ipaqSf);
    await tap(tester, 'NEXT');
    for (final (activity, answer) in [
      ('all the vigorous activities', 'No days'),
      ('all the moderate activities', 'No days'),
      ('time you spent walking', '5 days'),
    ]) {
      expect(find.textContaining(activity), findsOneWidget);
      await tap(tester, 'NEXT');
      await tap(tester, answer);
      await tap(tester, 'NEXT');
    }
    await tester.enterText(find.byType(TextFormField).last, '40');
    await tester.pumpAndSettle();
    await tap(tester, 'NEXT');
    await tap(tester, 'NEXT');
    await tap(tester, 'Skip these questions');
    await tap(tester, 'DONE');
    final score = CarpSurveys.ipaqSf.score(results.single)!;
    expect(score.total, 3.3 * 5 * 40);
    expect(score[IpaqSfScorer.sittingScale], isNull);
  });

  testWidgets('a slider explains how to choose zero', (tester) async {
    final results = await show(tester, CarpSurveys.dailyStress);
    await tap(tester, 'NEXT');
    expect(find.textContaining('slide it back'), findsOneWidget);

    // Research Package does not count an untouched slider as an answer.
    await tap(tester, 'NEXT');
    expect(find.byType(Slider), findsOneWidget);

    final left = tester.getTopLeft(find.byType(Slider));
    final center = tester.getCenter(find.byType(Slider));
    await tester.tapAt(center);
    await tester.pumpAndSettle();
    await tester.tapAt(Offset(left.dx + 1, center.dy));
    await tester.pumpAndSettle();
    await tap(tester, 'NEXT');
    await tap(tester, 'DONE');
    final answers = SurveyAnswers.fromResult(
      results.single,
      surveyId: CarpSurveys.dailyStress.id,
    );
    expect(answers['level'], 0);
  });

  testWidgets('images are shown, and can be chosen as an answer', (
    tester,
  ) async {
    const survey = AppSurvey();
    final results = await show(tester, survey);
    final good = find.image(AssetImage(survey.mediaFile('good.png')));
    await tap(tester, 'NEXT');
    expect(good, findsOneWidget);
    await tap(tester, 'NEXT');
    await tester.tap(good);
    await tester.pumpAndSettle();
    expect(find.text('Good'), findsOneWidget);
    await tap(tester, 'NEXT');
    await tap(tester, 'DONE');
    final answers = SurveyAnswers.fromResult(
      results.single,
      surveyId: survey.id,
    );
    expect(answers['mood'], 2);
  });
}
