import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:research_package/research_package.dart';

import '../catalog/carp_surveys.dart';
import '../model/survey.dart';
import '../model/survey_translation.dart';
import 'flatten_texts.dart';

/// Loads the texts of surveys: the ones of the app where it has them, and
/// otherwise the ones which come with this package.
///
/// Give it the loaders of your app, such as the one which downloads the
/// translations of the study:
///
/// ```dart
/// RPLocalizationsDelegate(loaders: [
///   SurveyLocalizationLoader(appLoaders: [studyLoader]),
/// ])
/// ```
///
/// A text comes from the first of these which has it:
///
/// 1. the app
/// 2. this package, in the language of the app
/// 3. this package, in English
///
/// The same loader creates the translation file a study uploads to the server,
/// as [load] returns all texts in the format the apps read.
class SurveyLocalizationLoader implements LocalizationLoader {
  /// Creates a loader for the texts of [surveys].
  const SurveyLocalizationLoader({
    this.surveys = CarpSurveys.all,
    this.appLoaders = const [],
    this.includeDrafts = false,
    this.bundle,
  });

  /// The language every survey is available in.
  static const fallbackLanguage = 'en';

  /// The languages the shared texts, such as the closing page, are in.
  static const commonLanguages = {'da', 'de', 'en', 'es', 'fr'};

  /// The surveys to load texts for.
  final List<Survey> surveys;

  /// The loaders of the app. Later ones win over earlier ones.
  ///
  /// All their texts are loaded, also the ones which are not about surveys. A
  /// loader without texts for a language has to return an empty map.
  final List<LocalizationLoader> appLoaders;

  /// Whether to use translations nobody has checked yet.
  final bool includeDrafts;

  /// Where to load the files of the surveys from. The default is [rootBundle].
  final AssetBundle? bundle;

  /// All texts for [locale], as a flat map with dot-separated keys.
  @override
  Future<Map<String, String>> load(Locale locale) async {
    final [english, translated, ...app] = await Future.wait([
      loadLanguage(fallbackLanguage),
      loadLanguage(locale.languageCode),
      for (final loader in appLoaders) loader.load(locale).then(flattenTexts),
    ]);
    return {
      ...english,
      ...translated,
      for (final texts in app)
        for (final MapEntry(:key, value: text) in texts.entries)
          if (_isFromApp(key, text, english[key])) key: text,
    };
  }

  /// The texts of this package in [languageCode] only, without the texts of the
  /// app and without English for the missing ones.
  ///
  /// For apps which combine the languages of several sources themselves.
  Future<Map<String, String>> loadLanguage(String languageCode) async {
    final files = await Future.wait([
      if (commonLanguages.contains(languageCode))
        _read(
          '${Survey.packageTranslationsPath}/common/$languageCode.json',
          '${Survey.translationNamespace}.common.',
        ),
      for (final survey in surveys)
        if (_isUsable(survey, languageCode))
          _read(
            '${survey.translationsPath}/$languageCode.json',
            survey.textKey(''),
          ),
    ]);
    return {for (final texts in files) ...texts};
  }

  /// The keys of the survey texts which are shown in English for [locale],
  /// because neither the app nor this package translates them.
  ///
  /// Check this before uploading the translations of a study. Texts without
  /// letters, such as "10", are not included.
  Future<List<String>> untranslatedKeys(Locale locale) async {
    if (locale.languageCode == fallbackLanguage) return const [];
    final [english, translated, texts] = await Future.wait([
      loadLanguage(fallbackLanguage),
      loadLanguage(locale.languageCode),
      load(locale),
    ]);
    return [
      for (final MapEntry(:key, value: text) in english.entries)
        if (texts[key] == text &&
            !translated.containsKey(key) &&
            text.contains(RegExp('[A-Za-z]')))
          key,
    ];
  }

  /// Whether to use the [text] the app has for [key].
  ///
  /// Not if it is the [english] text of this package. Apps and studies which
  /// have no translation often fill in the English text, and that must not hide
  /// a translation in this package. Blank texts and texts which only repeat the
  /// key are missing translations as well.
  static bool _isFromApp(String key, String text, String? english) =>
      english == null ||
      (text.trim().isNotEmpty && text != key && text != english);

  bool _isUsable(Survey survey, String language) {
    final status = survey.metadata.translationFor(language)?.status;
    if (status == null) return false;
    return includeDrafts || status != TranslationStatus.draft;
  }

  /// The texts in the file at [path] with a key which starts with [prefix].
  ///
  /// The file of an app can have other texts than the ones of the survey.
  Future<Map<String, String>> _read(String path, String prefix) async {
    final json = await (bundle ?? rootBundle).loadString(path, cache: false);
    return flattenTexts(jsonDecode(json) as Map<String, dynamic>)
      ..removeWhere((key, _) => !key.startsWith(prefix));
  }
}
