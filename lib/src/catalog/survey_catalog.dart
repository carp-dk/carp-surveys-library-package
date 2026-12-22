import '../model/survey.dart';
import '../model/survey_category.dart';
import '../model/survey_translation.dart';

/// A collection of surveys which can be searched.
///
/// Use `CarpSurveys.catalog` for the surveys in this package, or create your
/// own to add surveys from your app or to offer only some of them.
class SurveyCatalog {
  /// Creates a catalogue of [surveys].
  const SurveyCatalog(this.surveys);

  /// All surveys in the catalogue.
  final List<Survey> surveys;

  /// The categories which have at least one survey, in a fixed order.
  List<SurveyCategory> get categories => [
    for (final category in SurveyCategory.values)
      if (inCategory(category).isNotEmpty) category,
  ];

  /// The survey with [id], or `null` if it is not in the catalogue.
  Survey? byId(String id) {
    for (final survey in surveys) {
      if (survey.id == id) return survey;
    }
    return null;
  }

  /// The surveys which are relevant to [category].
  ///
  /// Surveys which have it as their home category come first. Leave out the
  /// ones which only share it by setting [includeShared] to false.
  List<Survey> inCategory(
    SurveyCategory category, {
    bool includeShared = true,
  }) => [
    for (final survey in surveys)
      if (survey.metadata.category == category) survey,
    if (includeShared)
      for (final survey in surveys)
        if (survey.metadata.sharedCategories.contains(category)) survey,
  ];

  /// The surveys which can be shown in the language with [languageCode].
  List<Survey> availableIn(String languageCode, {bool includeDrafts = false}) =>
      [
        for (final survey in surveys)
          if (survey.metadata.translationFor(languageCode) case final found?
              when includeDrafts || found.status != TranslationStatus.draft)
            survey,
      ];
}
