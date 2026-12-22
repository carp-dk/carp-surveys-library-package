import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/app_survey.dart';

/// The texts which come with this package. See `app_texts_test.dart` for how
/// they are combined with the ones of an app.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<Map<String, String>> load(
    String language, {
    bool includeDrafts = false,
  }) => SurveyLocalizationLoader(
    includeDrafts: includeDrafts,
  ).load(Locale(language));

  test('loads the texts in the language of the app', () async {
    final texts = await load('da');
    expect(texts['survey.who5.options.5'], 'Hele tiden');
    expect(texts['survey.common.completion.title'], 'Færdig');
  });

  test('uses English for surveys without a translation', () async {
    final texts = await load('da');
    expect(texts[CarpSurveys.sus.title], 'System Usability Scale (SUS)');
  });

  test('uses English for languages without any translation', () async {
    expect(await load('sv'), await load('en'));
  });

  test('only uses drafts when asked to', () async {
    final title = CarpSurveys.dailySymptoms.title;
    expect((await load('da'))[title], 'Symptoms');
    expect((await load('da', includeDrafts: true))[title], 'Symptomer');
  });

  test('only loads the texts of the given surveys', () async {
    const loader = SurveyLocalizationLoader(surveys: [CarpSurveys.who5]);
    final texts = await loader.load(const Locale('en'));
    expect(texts, contains(CarpSurveys.who5.title));
    expect(texts, isNot(contains(CarpSurveys.phq9.title)));
  });

  test('loads the texts of a survey which is part of the app', () async {
    final loader = SurveyLocalizationLoader(
      surveys: const [CarpSurveys.who5, AppSurvey()],
      bundle: AppBundle(),
    );
    final texts = await loader.load(const Locale('da'));
    expect(texts['survey.app_survey.title'], 'Mood');
    expect(texts['survey.who5.options.0'], 'På intet tidspunkt');
  });

  test('only uses the texts of that survey from the file of the app', () async {
    // The others come from `appLoaders`, which know when they are missing.
    final loader = SurveyLocalizationLoader(
      surveys: const [CarpSurveys.who5, AppSurvey()],
      bundle: AppBundle(),
    );
    final texts = await loader.loadLanguage('en');
    expect(texts, isNot(contains('app.title')));
    expect(texts[CarpSurveys.who5.title], 'WHO-5 Well-Being Index');
  });

  group('loadLanguage', () {
    const loader = SurveyLocalizationLoader();

    test('does not fill in English', () async {
      final texts = await loader.loadLanguage('da');
      expect(texts, contains(CarpSurveys.who5.title));
      expect(texts, isNot(contains(CarpSurveys.sus.title)));
    });

    test('is empty for languages without any translation', () async {
      expect(await loader.loadLanguage('sv'), isEmpty);
    });
  });
}
