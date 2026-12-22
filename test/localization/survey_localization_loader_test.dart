import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:research_package/research_package.dart';

class _AppSurvey extends Survey {
  const _AppSurvey();

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'app_survey',
    name: 'A survey of the app',
    category: SurveyCategory.sleep,
    license: SurveyLicense.carp,
    references: [SurveyReference('The app')],
    minutesToComplete: 1,
    expire: Duration(days: 1),
  );

  @override
  String get translationsPath => 'assets/surveys/app_survey';

  @override
  RPOrderedTask createTask() => steps.task([]);
}

/// Has the files of the package, and one survey of an app.
class _AppBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    if (key != 'assets/surveys/app_survey/en.json') return rootBundle.load(key);
    final bytes = Uint8List.fromList('{"title": "Hello"}'.codeUnits);
    return ByteData.sublistView(bytes);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<Map<String, dynamic>> load(
    String language, {
    bool includeDrafts = false,
  }) => SurveyLocalizationLoader(
    includeDrafts: includeDrafts,
  ).load(Locale(language));

  test('loads the texts in the language of the app', () async {
    final texts = await load('da');
    expect(texts['carp_surveys.who5.options.5'], 'Hele tiden');
    expect(texts['carp_surveys.common.completion.title'], 'Færdig');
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
      surveys: const [CarpSurveys.who5, _AppSurvey()],
      bundle: _AppBundle(),
    );
    final texts = await loader.load(const Locale('da'));
    expect(texts['carp_surveys.app_survey.title'], 'Hello');
    expect(texts['carp_surveys.who5.options.0'], 'På intet tidspunkt');
  });

  test('lets the app override a text', () async {
    final delegate = RPLocalizationsDelegate(
      loaders: [
        const SurveyLocalizationLoader(),
        MapLocalizationLoader({
          'en': {CarpSurveys.who5.title: 'How are you?'},
        }),
      ],
    );
    final localizations = await delegate.load(const Locale('en'));
    expect(localizations.translate(CarpSurveys.who5.title), 'How are you?');
  });
}
