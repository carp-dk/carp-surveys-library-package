import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:research_package/research_package.dart';

import '../catalog/carp_surveys.dart';
import '../model/survey.dart';
import '../model/survey_translation.dart';

/// Loads the texts of surveys, in the language of the app where available.
///
/// Add it to the localization delegate of Research Package:
///
/// ```dart
/// RPLocalizationsDelegate(loaders: [
///   const SurveyLocalizationLoader(),
///   const AssetLocalizationLoader(), // the texts of your app
/// ])
/// ```
///
/// Later loaders override earlier ones, so the app can replace any text by
/// using the same key. Texts which are not translated are shown in English.
class SurveyLocalizationLoader implements LocalizationLoader {
  /// Creates a loader for the texts of [surveys].
  ///
  /// Texts come from [bundle], which is the [rootBundle] unless given.
  const SurveyLocalizationLoader({
    this.surveys = CarpSurveys.all,
    this.includeDrafts = false,
    this.bundle,
  });

  /// The language every survey is available in.
  static const fallbackLanguage = 'en';

  /// The languages the shared texts, such as the closing page, are in.
  static const commonLanguages = {'da', 'de', 'en', 'es', 'fr'};

  /// The surveys to load texts for.
  final List<Survey> surveys;

  /// Whether to use translations nobody has checked yet.
  final bool includeDrafts;

  /// Where to load the translation files from.
  final AssetBundle? bundle;

  @override
  Future<Map<String, dynamic>> load(Locale locale) async {
    final language = locale.languageCode;
    final texts = await Future.wait([
      _load(
        '${Survey.packageTranslationsPath}/common',
        '${Survey.translationNamespace}.common',
        commonLanguages.contains(language) ? language : null,
      ),
      for (final survey in surveys)
        _load(
          survey.translationsPath,
          '${Survey.translationNamespace}.${survey.id}',
          _isUsable(survey, language) ? language : null,
        ),
    ]);
    return {for (final text in texts) ...text};
  }

  bool _isUsable(Survey survey, String language) {
    final status = survey.metadata.translationFor(language)?.status;
    if (status == null) return false;
    return includeDrafts || status != TranslationStatus.draft;
  }

  /// The English texts in [folder], overridden by the ones in [language].
  Future<Map<String, String>> _load(
    String folder,
    String prefix,
    String? language,
  ) async {
    final texts = <String, String>{};
    for (final code in {fallbackLanguage, ?language}) {
      final json = await (bundle ?? rootBundle).loadString(
        '$folder/$code.json',
        cache: false,
      );
      texts.addAll(
        AssetLocalizations.flatten({
          prefix: jsonDecode(json) as Map<String, dynamic>,
        }),
      );
    }
    return texts;
  }
}
