import 'dart:convert';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:research_package/research_package.dart';

/// Has the texts an app downloads from the server, by language.
///
/// Like the loaders in CARP apps, it can fill in English for what is missing.
class _StudyLoader implements LocalizationLoader {
  _StudyLoader(this.texts, {this.fillInEnglish = false});

  final Map<String, Map<String, String>> texts;
  final bool fillInEnglish;

  @override
  Future<Map<String, String>> load(Locale locale) async => {
    if (fillInEnglish) ...?texts['en'],
    ...?texts[locale.languageCode],
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final title = CarpSurveys.who5.title;
  const who5 = [CarpSurveys.who5];
  const danish = Locale('da');

  Future<Map<String, String>> load(
    List<LocalizationLoader> appLoaders, {
    Locale locale = danish,
  }) => SurveyLocalizationLoader(
    surveys: who5,
    appLoaders: appLoaders,
  ).load(locale);

  test('the texts of the app win over the ones of the package', () async {
    final texts = await load([
      _StudyLoader({
        'da': {title: 'Dit velbefindende', 'app.start': 'Start'},
      }),
    ]);
    expect(texts[title], 'Dit velbefindende');
    expect(texts['app.start'], 'Start');
    expect(texts['survey.who5.options.5'], 'Hele tiden');
  });

  test('later loaders of the app win over earlier ones', () async {
    final texts = await load([
      _StudyLoader({
        'da': {title: 'From the app'},
      }),
      _StudyLoader({
        'da': {title: 'From the study'},
      }),
    ]);
    expect(texts[title], 'From the study');
  });

  test('the texts of the package are used when the app has none', () async {
    final own = await load(const []);
    expect(await load([_StudyLoader(const {})]), own);
  });

  for (final missing in ['', '  ', title]) {
    test('"$missing" from the app counts as missing', () async {
      final texts = await load([
        _StudyLoader({
          'da': {title: missing, 'app.hint': ''},
        }),
      ]);
      expect(texts[title], 'WHO-5 Trivselsindeks');
      expect(texts['app.hint'], '', reason: 'Not a text of a survey');
    });
  }

  test('English filled in by the app does not hide a translation', () async {
    final english = await load(const [], locale: const Locale('en'));
    final texts = await load([
      _StudyLoader({'en': english}, fillInEnglish: true),
    ]);
    expect(texts[title], 'WHO-5 Trivselsindeks');
  });

  test('a changed English text is used if the app fills it in', () async {
    final texts = await load([
      _StudyLoader({
        'en': {title: 'How are you?'},
      }, fillInEnglish: true),
    ]);
    expect(texts[title], 'How are you?');
  });

  test('new texts from the server are used after a reload', () async {
    final server = <String, Map<String, String>>{};
    final delegate = RPLocalizationsDelegate(
      loaders: [
        SurveyLocalizationLoader(
          surveys: who5,
          appLoaders: [_StudyLoader(server)],
        ),
      ],
    );
    expect(
      (await delegate.load(danish)).translate(title),
      'WHO-5 Trivselsindeks',
    );
    server['da'] = {title: 'Hentet'};
    expect((await delegate.load(danish)).translate(title), 'Hentet');
  });

  test('the texts can be uploaded, downloaded and used again', () async {
    const surveys = [CarpSurveys.who5, CarpSurveys.peg];
    final uploaded = jsonEncode(
      await SurveyLocalizationLoader(
        surveys: surveys,
        appLoaders: [
          _StudyLoader({
            'da': {'study.title': 'Mit studie'},
          }),
        ],
      ).load(danish),
    );
    final downloaded = jsonDecode(uploaded) as Map<String, dynamic>;
    expect(downloaded.values, everyElement(isA<String>()));
    expect(downloaded['study.title'], 'Mit studie');
    for (final survey in surveys) {
      expect(downloaded, contains(survey.title));
    }

    final texts = await SurveyLocalizationLoader(
      appLoaders: [
        _StudyLoader({'da': downloaded.cast()}),
      ],
    ).load(danish);
    for (final MapEntry(:key, :value) in downloaded.entries) {
      expect(texts[key], value);
    }
  });

  group('untranslatedKeys', () {
    final question = CarpSurveys.peg.textKey('items.1');
    final number = CarpSurveys.peg.textKey('pain_options.5');

    Future<List<String>> keys(
      String language, [
      Map<String, String> study = const {},
    ]) => SurveyLocalizationLoader(
      surveys: const [CarpSurveys.who5, CarpSurveys.peg],
      appLoaders: [
        _StudyLoader({language: study}),
      ],
    ).untranslatedKeys(Locale(language));

    test('lists what is shown in English', () async {
      final missing = await keys('da');
      expect(missing, everyElement(startsWith('survey.peg.')));
      expect(missing, contains(question));
      expect(missing, isNot(contains(number)), reason: 'The same everywhere');
    });

    test('leaves out what the app translates', () async {
      final missing = await keys('da', {question: 'Hvor stærke smerter ...?'});
      expect(missing, isNot(contains(question)));
      expect(missing, isNotEmpty);
    });

    test('is empty in English', () async {
      expect(await keys('en'), isEmpty);
    });
  });
}
